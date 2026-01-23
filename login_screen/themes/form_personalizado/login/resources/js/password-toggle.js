(function () {
  function setup() {
    var btn = document.querySelector('.toggle-password');
    var input = document.querySelector('input[type="password"]');

    if (!btn || !input) return;

    btn.addEventListener('click', function (e) {
      e.preventDefault();
      var isPassword = input.getAttribute('type') === 'password';
      input.setAttribute('type', isPassword ? 'text' : 'password');
      btn.setAttribute('aria-pressed', String(isPassword));
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', setup);
  } else {
    setup();
  }
})();
