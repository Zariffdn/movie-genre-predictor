{{flutter_js}}
{{flutter_build_config}}

// Removes the loading spinner from index.html once Flutter has drawn its
// first frame (the app's own loading screen), so the page is never blank in
// between. Until then Flutter's view is transparent and the spinner shows
// through it.
function removeSpinner() {
  document.getElementById('loading')?.remove();
}
window.addEventListener('flutter-first-frame', removeSpinner, { once: true });

// There's no service worker: Flutter's is deprecated, and the one it still
// generates only unregisters itself.
// https://docs.flutter.dev/platform-integration/web/initialization
_flutter.loader.load({
  onEntrypointLoaded: async function (engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine();
    await appRunner.runApp();
    // In case a later Flutter release stops sending flutter-first-frame.
    setTimeout(removeSpinner, 5000);
  },
});
