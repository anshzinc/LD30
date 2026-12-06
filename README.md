LD30
====

Small game I made in a couple of hours for Ludum Dare.

Play it
-------

The original 2014 Flash build (`LD30/export/flash/bin/LD30.swf`) runs in a
modern browser through [Ruffle](https://ruffle.rs), a Flash emulator, via
`index.html`. From this folder:

    python3 -m http.server 8000 --bind 127.0.0.1

then open http://localhost:8000. Click **PLAY**, use the arrow keys to fly and
Space to shoot. Don't hit the ground.

On a phone, play in landscape. Put your left thumb anywhere on the left half
of the screen and drag to fly: a joystick appears under it, and pushing it
diagonally points the plane (and its guns) at a corner. The FIRE button is
bottom right; hold it to keep firing.
To open it from a phone on the same Wi-Fi, leave out `--bind 127.0.0.1` (this
shares the folder with your local network while the server runs) and visit
`http://<your computer's IP>:8000`.

Ruffle is loaded from unpkg.com, so the page needs an internet connection.

Android app
-----------

`android/` wraps the same page in a full-screen, landscape Android app with
Ruffle and the game bundled in, so it plays offline. To build it you need a
JDK (17+) and the Android SDK:

    android/build-apk.sh

That writes `android/ET-Invasion.apk`. Copy it to your phone and open it to
install (Android will ask you to allow installing apps from that source). With
the phone plugged in and USB debugging on, `adb install -r android/ET-Invasion.apk`
works too.
