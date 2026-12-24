(function () {
  var b = document.createElement('button');
  b.type = 'button';
  b.className = 'ray-dots';
  b.setAttribute('aria-label', 'Menu');
  b.setAttribute('aria-expanded', 'false');
  b.innerHTML = '<span></span>';

  function column(title, links) {
    return '<div><h3>' + title + '</h3><ul>' + links.map(function (l) {
      return '<li><a href="' + l[1] + '">' + l[0] + '</a></li>';
    }).join('') + '</ul></div>';
  }
  var m = document.createElement('div');
  m.className = 'ray-menu';
  m.setAttribute('role', 'dialog');
  m.setAttribute('aria-modal', 'true');
  m.setAttribute('aria-label', 'Site menu');
  m.setAttribute('data-lenis-prevent', '');
  m.innerHTML = '<div class="ray-menu-panel"><button type="button" class="ray-menu-close" aria-label="Close menu">&times;</button><div class="ray-menu-grid">'
    + column('Company', [['Home', '/'], ['About us', '/about'], ['Contact us', '/contact-us']])
    + column('Services', [['Content Syndication', '/services/content-syndication'], ['Account-Based Marketing', '/services/account-based-marketing'], ['Lead Generation (MQL, HQL, BANT)', '/services/hql-bant-lead-generation'], ['List &amp; Data Services', '/services/custom-list-building'], ['Appointment Setting', '/services/appointment-setting'], ['Email Marketing', '/services/email-marketing']])
    + column('Insights', [['Case studies', '/projects'], ['Blog', '/blog']])
    + '<a class="ray-menu-card" href="/contact-us"><video muted loop playsinline preload="none" aria-hidden="true" src="/assets/menu-video-orange.mp4"></video><span>Book a call with our team</span></a>'
    + '</div><div class="ray-menu-foot"><a href="/services/privacy-policy">Privacy policy</a></div></div>';
  var close = m.querySelector('.ray-menu-close');
  var video = m.querySelector('video');
  video.muted = true;

  function set(open) {
    if (open === m.classList.contains('is-open')) return;
    m.classList.toggle('is-open', open);
    b.setAttribute('aria-expanded', String(open));
    if (open) {
      var p = video.play(); if (p) p.catch(function () {});
      setTimeout(function () { m.tabIndex = -1; m.focus({ preventScroll: true }); }, 50);
    } else {
      video.pause();
      b.focus({ preventScroll: true });
    }
  }
  b.addEventListener('click', function () { set(true); });
  m.addEventListener('click', function (e) { if (e.target === m || e.target === close) set(false); });
  ['wheel', 'touchmove'].forEach(function (type) {
    m.addEventListener(type, function (e) {
      e.stopPropagation();
      if (m.scrollHeight <= m.clientHeight) e.preventDefault();
    }, { passive: false });
  });
  document.addEventListener('keydown', function (e) {
    if (!m.classList.contains('is-open')) return;
    if (e.key === 'Escape') return set(false);
    if (e.key !== 'Tab') return;
    var f = m.querySelectorAll('a, button'), first = f[0], last = f[f.length - 1];
    if (e.shiftKey && (document.activeElement === first || document.activeElement === m)) { e.preventDefault(); last.focus(); }
    else if (!e.shiftKey && document.activeElement === last) { e.preventDefault(); first.focus(); }
  });
  document.body.appendChild(b);
  document.body.appendChild(m);
})();


/* ray-video-11 */
(function () {
  function add() {
    var box = document.querySelector('.framer-x0f5xz');
    if (!box || box.querySelector('.ray-video')) return;
    var v = document.createElement('video');
    v.className = 'ray-video';
    v.muted = v.defaultMuted = v.loop = v.autoplay = v.playsInline = true;
    v.setAttribute('muted', ''); v.setAttribute('playsinline', ''); v.setAttribute('aria-hidden', 'true');
    v.src = '/assets/hero-video-rays.mp4';
    box.appendChild(v);
    var p = v.play(); if (p) p.catch(function () {});
  }
  new MutationObserver(add).observe(document.documentElement, { childList: true, subtree: true });
  add();
})();
