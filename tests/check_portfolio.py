"""Validate the static portfolio without third-party dependencies."""
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit, unquote
import struct

ROOT = Path(__file__).resolve().parents[1]


class Page(HTMLParser):
    def __init__(self):
        super().__init__()
        self.ids = set()
        self.links = []
        self.errors = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if "id" in attrs:
            if attrs["id"] in self.ids:
                self.errors.append(f"Duplicate id: {attrs['id']}")
            self.ids.add(attrs["id"])
        for key in ("href", "src"):
            if key in attrs:
                self.links.append(attrs[key])
        if tag == "iframe":
            self.errors.append("Unexpected runtime element: iframe")
        if tag == "script" and (attrs.get("src") != "assets/js/navigation.js?v=2" or "defer" not in attrs):
            self.errors.append("Only the deferred local navigation script is allowed")
        if tag == "img" and "alt" not in attrs:
            self.errors.append("Image missing alt text")


def main():
    page = Page()
    page.feed((ROOT / "index.html").read_text(encoding="utf-8"))
    for link in page.links:
        parts = urlsplit(link)
        if parts.scheme or parts.netloc:
            continue
        if not parts.path and parts.fragment and parts.fragment not in page.ids:
            page.errors.append(f"Missing anchor: {link}")
        if parts.path:
            target = ROOT / "index.html" if parts.path == "/" else ROOT / unquote(parts.path.lstrip("/"))
            if not target.is_file():
                page.errors.append(f"Missing file: {link}")
    image = (ROOT / "assets/social-card.png").read_bytes()
    if image[:8] != b"\x89PNG\r\n\x1a\n" or struct.unpack(">II", image[16:24]) != (1200, 630):
        page.errors.append("Social card must be a 1200x630 PNG")
    if not (ROOT / "assets/js/navigation.js").is_file():
        page.errors.append("Missing local navigation script")
    if page.errors:
        raise SystemExit("\n".join(page.errors))
    print("Portfolio checks passed.")


if __name__ == "__main__":
    main()
