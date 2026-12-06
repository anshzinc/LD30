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

On a phone the page shows on-screen arrow and FIRE buttons; play in landscape.
To open it from a phone on the same Wi-Fi, leave out `--bind 127.0.0.1` (this
shares the folder with your local network while the server runs) and visit
`http://<your computer's IP>:8000`.

Ruffle is loaded from unpkg.com, so the page needs an internet connection.
