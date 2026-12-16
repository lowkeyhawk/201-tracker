# 201-tracker

## Running locally

Double-click `start.bat`.

It checks that Node.js is installed, then either starts the dev server (if the
folder contains a `package.json`) or serves the compiled files in this folder.
It prints the address for this PC and for other devices on the same network.

Keep the window open - closing it stops the server. If the port is already in
use, use whatever address the window prints.

Requirements: Node.js. `npx` ships with it.

## Using it from other devices

Open the printed address on any device on the same Wi-Fi or network, for example
http://192.168.1.10:5173. Nothing needs installing on that device; the server
runs on the PC that double-clicked the bat.

Windows may prompt to allow Node on private networks. Allow it, or add a firewall
rule for TCP port 5173. If the page never loads, that prompt or the firewall is
usually the reason.

## Deploying

Any static host works, because the app talks straight to Supabase and needs no
server code: Cloudflare Pages, GitHub Pages, nginx, or object storage.

- build command: npm run build
- output directory: dist
- environment variables: VITE_SUPABASE_URL and VITE_SUPABASE_PUBLISHABLE_KEY

Use the publishable key, never the secret or service key. Both are baked into
the bundle at build time, so set them before building.

Note: this folder currently contains compiled files only - JS, CSS and fonts -
with no index.html and no assets folder, so it cannot be served as it stands. If
you have the project source, build it and deploy the output folder instead.

## Data

The records live in Supabase, not in this repository. Only logins listed in the
hr_staff table can view or edit them.