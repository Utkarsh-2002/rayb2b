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

/* dummy hero copy, replace before going live */
(function () {
  var c = document.createElement('div');
  c.className = 'ray-copy';
  c.innerHTML =
    '<p class="ray-lead">Scōtt is the most widely integrated <br>digital-to-fiat currency today. Buy, <br>sell, and use Scōtt tokens at our <br>exchange and service providers.</p>' +
    '<div class="ray-stats">' +
    '<div><h3>$620B Transactions</h3><p>Scott currently has around $620B locked in transactions.</p></div>' +
    '<div><h3>71M+ Wallets</h3><p>Over 71M wallets and services have integrated Scott.</p></div>' +
    '</div>';
  var l = document.createElement('div');
  l.className = 'ray-label';
  l.innerHTML = '<i>01</i>Introduction';
  document.body.appendChild(c);
  document.body.appendChild(l);
})();
