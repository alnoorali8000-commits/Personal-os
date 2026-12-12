PERSONAL OS — PWA package

Upload the CONTENTS of this folder to the ROOT of the existing GitHub Pages repository,
replacing the old index.html and adding manifest.webmanifest, sw.js and icons/.

Required files at the site root:
- index.html
- manifest.webmanifest
- sw.js
- icons/icon-192.png
- icons/icon-512.png

Then wait for GitHub Pages to redeploy and open the site in Chrome on Android.
In Chrome: ⋮ > Install app (or Add to Home screen). If only "shortcut" appears,
the new manifest/service worker may not have deployed yet; reload the site after deployment.

Offline behavior: after the app has loaded online once and the service worker has installed,
the app shell can open offline. Data remains in this browser/device's local storage.
This does NOT sync data between phone and laptop. Keep using Export JSON for backups.
