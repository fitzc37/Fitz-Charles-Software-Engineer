(() => {
  const header = document.querySelector('.site-header');
  const toggle = document.querySelector('.nav-toggle');
  const nav = document.querySelector('#site-nav');
  const backTop = document.querySelector('.back-top');
  if (!header || !toggle || !nav) return;

  const mobile = window.matchMedia('(max-width: 620px)');
  const links = [...nav.querySelectorAll('a[href^="#"]')];
  const sections = links.map(link => document.querySelector(link.getAttribute('href'))).filter(Boolean);
  let previousY = window.scrollY;
  let scheduled = false;

  function setMenu(open) {
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Close navigation' : 'Open navigation');
    nav.classList.toggle('is-open', open);
    nav.inert = mobile.matches && !open;
    if (open) header.classList.remove('is-hidden');
  }

  function syncViewport() {
    setMenu(false);
    nav.inert = mobile.matches;
  }

  toggle.addEventListener('click', () => setMenu(toggle.getAttribute('aria-expanded') !== 'true'));
  nav.addEventListener('click', event => {
    if (event.target.closest('a')) setMenu(false);
  });
  document.addEventListener('keydown', event => {
    if (event.key === 'Escape' && toggle.getAttribute('aria-expanded') === 'true') {
      setMenu(false);
      toggle.focus();
    }
  });
  mobile.addEventListener('change', syncViewport);
  syncViewport();

  function updateScroll() {
    const y = Math.max(0, window.scrollY);
    const delta = y - previousY;
    header.classList.toggle('is-scrolled', y > 24);
    if (backTop) backTop.classList.toggle('is-visible', y > 140);
    if (toggle.getAttribute('aria-expanded') !== 'true') {
      if (y < 80 || delta < -5) header.classList.remove('is-hidden');
      else if (y > 120 && delta > 5) header.classList.add('is-hidden');
    }
    previousY = y;
    scheduled = false;
  }

  window.addEventListener('scroll', () => {
    if (!scheduled) {
      scheduled = true;
      window.requestAnimationFrame(updateScroll);
    }
  }, { passive: true });
  updateScroll();

  if ('IntersectionObserver' in window) {
    const observer = new IntersectionObserver(entries => {
      const visible = entries.filter(entry => entry.isIntersecting).sort((a, b) => b.intersectionRatio - a.intersectionRatio)[0];
      if (!visible) return;
      for (const link of links) {
        if (link.getAttribute('href') === `#${visible.target.id}`) link.setAttribute('aria-current', 'location');
        else link.removeAttribute('aria-current');
      }
    }, { rootMargin: '-18% 0px -62% 0px', threshold: [0, .15, .4, .7] });
    sections.forEach(section => observer.observe(section));

    const revealItems = document.querySelectorAll('.reveal');
    if (revealItems.length && !window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      document.documentElement.classList.add('has-scroll-reveal');
      const revealObserver = new IntersectionObserver(entries => {
        for (const entry of entries) {
          if (!entry.isIntersecting) continue;
          entry.target.classList.add('is-visible');
          revealObserver.unobserve(entry.target);
        }
      }, { rootMargin: '0px 0px -8% 0px', threshold: 0.12 });
      revealItems.forEach(item => revealObserver.observe(item));
    }
  }
})();
