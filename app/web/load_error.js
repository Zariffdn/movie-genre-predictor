// If the app can't start, say so instead of spinning forever. That happens
// when WebAssembly is turned off (for example by Lockdown Mode on an iPhone or
// Mac) or when a download fails. Once the app is running the spinner is gone,
// and this does nothing.
//
// It lives in its own file, not inline in index.html, so the page's
// Content-Security-Policy can allow scripts from this site only.
(function () {
  function showLoadError() {
    var loading = document.getElementById('loading');
    if (!loading) return;
    loading.innerHTML =
      '<p class="message">Movie Genre Predictor couldn\'t start. ' +
      'Check your connection and reload the page. If that doesn\'t help, ' +
      'your browser may have WebAssembly turned off (for example by ' +
      'Lockdown Mode on an iPhone or Mac).</p>';
  }
  // `true` also catches a script that fails to download, whose error
  // event doesn't bubble up to the window.
  window.addEventListener('error', showLoadError, true);
  window.addEventListener('unhandledrejection', showLoadError);
})();
