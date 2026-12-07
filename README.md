# Study Hall War

A stick-figure army battle drawn on notebook paper, like the ones from the back of a school notebook.

Draw the hills, parachute troops in, grab tanks, call in choppers and bombers, and flatten the other fort.

- **1 player:** you are the blue pen against the red pen. Choose Easy, Normal or Hard for the computer. Tap the page to drop units, drag to look around, keys 1–5 pick a unit.
- **2 players:** share one screen. Each player taps their own half of the page, or use the keyboard.
  Blue: A/D aim, W/S pick, Space drop. Red: ←/→ aim, ↑/↓ pick, Enter drop.

- **Online:** two devices. One player presses Host and gets a four-letter room code or an invite link. The other joins with it and plays the red pen.
- **Free draw:** draw both armies yourself and watch them fight. Drag units onto the page in the order you want them to arrive, adjust when each one drops in on the timeline, then press Play.

The whole game is one file, `index.html`. `build.sh` wraps the game source into that file.

## Online play and data

Online play connects the two devices directly with WebRTC. The PeerJS library is loaded from unpkg.com and its
public server (0.peerjs.com) introduces the two devices, so each device's IP address is visible to that server
and to the other player. Only game moves are sent. The game has no accounts, analytics or ads, and stores
nothing. The host's device runs the battle, so the match pauses if the host's tab is hidden.
