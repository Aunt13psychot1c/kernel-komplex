# Kernel Komplex

A tiny Android app that opens https://www.komplex.city/28-1.php live, full screen, in portrait.

- Links on komplex.city stay in the app; links to any other site open in the phone's browser.
- Back button goes back a page, then closes the app.
- Videos can go full screen; if there's no internet it shows "no signal" with a try again button.
- Package: city.komplex.kernel, min Android 5.0, target Android 14.

Build (Ubuntu): `apt install aapt apksigner zipalign android-sdk-platform-23 dalvik-exchange`, then `sh build.sh keystore.jks password`.