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

