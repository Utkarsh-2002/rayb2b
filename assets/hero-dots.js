(function () {
  var b = document.createElement('button');
  b.type = 'button';
  b.className = 'ray-dots';
  b.setAttribute('aria-label', 'Menu');
  b.setAttribute('aria-expanded', 'false');
  b.innerHTML = '<span></span>';
  function set(open) {
    document.documentElement.classList.toggle('ray-menu-open', open);
    b.setAttribute('aria-expanded', String(open));
  }
  b.addEventListener('click', function () { set(b.getAttribute('aria-expanded') !== 'true'); });
  document.addEventListener('keydown', function (e) { if (e.key === 'Escape') set(false); });
  document.body.appendChild(b);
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
