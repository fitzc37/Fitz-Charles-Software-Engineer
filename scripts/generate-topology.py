"""Generate the portfolio's lightweight, original topology illustration."""
from math import sin, cos, pi, sqrt
from pathlib import Path


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def scale(a, k):
    return tuple(x * k for x in a)


def cross(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0])


def unit(a):
    return scale(a, 1 / sqrt(sum(x*x for x in a)))


def center(t):
    return ((2 + .78*cos(3*t))*cos(2*t),
            (2 + .78*cos(3*t))*sin(2*t), .78*sin(3*t))


def rotate(p):
    x, y, z = p
    a, b, c = .72, -.36, -.28
    y, z = y*cos(a)-z*sin(a), y*sin(a)+z*cos(a)
    x, z = x*cos(b)+z*sin(b), -x*sin(b)+z*cos(b)
    return (x*cos(c)-y*sin(c), x*sin(c)+y*cos(c), z)


def point(t, u):
    tangent = unit(sub(center(t+.001), center(t-.001)))
    normal = unit(cross(tangent, (0, 0, 1)))
    binormal = unit(cross(tangent, normal))
    outward = add(scale(normal, cos(u)), scale(binormal, sin(u)))
    p = rotate(add(center(t), scale(outward, .29)))
    n = rotate(outward)
    perspective = 1 / (1 - p[2] / 15)
    return (300 + p[0]*78*perspective, 235 + p[1]*68*perspective, n[2])


def path(samples):
    parts = []
    drawing = False
    for a, b in zip(samples, samples[1:]):
        visible = (a[2] + b[2]) / 2 > -.12
        if visible:
            if not drawing:
                parts.append(f"M{a[0]:.1f} {a[1]:.1f}")
            parts.append(f"L{b[0]:.1f} {b[1]:.1f}")
        drawing = visible
    return "".join(parts)


def main():
    lines = []
    for i in range(20):
        u = 2*pi*i/20
        lines.append(path([point(2*pi*j/180, u) for j in range(181)]))
    for i in range(90):
        t = 2*pi*i/90
        lines.append(path([point(t, 2*pi*j/24) for j in range(25)]))
    paths = "\n".join(f'<path d="{d}"/>' for d in lines if d)
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 470">
  <defs>
    <pattern id="grid" width="26" height="26" patternUnits="userSpaceOnUse">
      <path d="M26 0H0V26" fill="none" stroke="#7885aa" stroke-opacity=".2" stroke-width=".7"/>
    </pattern>
    <linearGradient id="wire" x1="0" x2="1" y1="1" y2="0">
      <stop stop-color="#ffb46d"/><stop offset=".45" stop-color="#b49dff"/>
      <stop offset="1" stop-color="#7ae5d4"/>
    </linearGradient>
  </defs>
  <rect width="600" height="470" fill="url(#grid)"/>
  <g fill="none" stroke="url(#wire)" stroke-width=".95" stroke-linecap="round" stroke-linejoin="round" opacity=".94">
{paths}
  </g>
</svg>
'''
    root = Path(__file__).resolve().parents[1]
    (root / "assets" / "topology.svg").write_text(svg, encoding="utf-8")


if __name__ == "__main__":
    main()
