# RaspiKiosk

Chromium kiosk mode deployment for Raspberry Pi. Locks down a Pi to a single webpage in fullscreen, hides all browser UI, redirects back to the homepage after inactivity, and optionally blocks social media via a Chrome extension.

## What it does

- Launches Chromium in fullscreen kiosk mode on boot via a systemd service
- Disables screen blanking, screensaver, and power management
- Hides the cursor after 5 seconds of inactivity
- Redirects the browser back to the homepage after 5 minutes of idle time
- Optionally blocks social media sites and redirects users away via a Chrome extension

## Requirements

- Raspberry Pi running Raspberry Pi OS with desktop
- Chromium browser (installed via prerequisite script if not present)

## Setup

### 1. Install prerequisites

On the Pi (via SSH or directly in terminal), create and run the install script:

```bash
sudo nano /home/$USER/InstallPrerequisites.sh
```

Paste the contents of `InstallPrerequisites.sh`, save, then run:

```bash
sudo chmod +x /home/$USER/InstallPrerequisites.sh
sudo /home/$USER/InstallPrerequisites.sh
```

> ⚠️ The script will reboot the Pi when complete.

### 2. Configure the kiosk script

After reboot, open Chromium and manually set your homepage. Test it with `ALT + HOME` — this is where the browser will return after inactivity.

Then create the kiosk script:

```bash
sudo nano /home/$USER/RaspiKiosk.sh
```

Paste the contents of `RaspiKiosk.sh`. Update the default landing page from `https://google.com/` to your chosen URL. Save and make it executable:

```bash
sudo chmod +x /home/$USER/RaspiKiosk.sh
```

### 3. Install the systemd service

```bash
sudo nano /lib/systemd/system/RaspiKiosk.service
```

Paste the contents of `RaspiKiosk.service`. Update `User=$USER` and `ExecStart` to reflect your actual username and file path. Then enable and start the service:

```bash
sudo systemctl enable RaspiKiosk.service
sudo systemctl start RaspiKiosk.service
```

> ⚠️ The service includes a 30-second startup delay to ensure the desktop environment is fully loaded before Chromium launches.

## Usage

Chromium will launch automatically on boot in kiosk mode. After 5 minutes of inactivity, the browser returns to the configured homepage.

To stop the kiosk service:

```bash
sudo systemctl stop RaspiKiosk.service
```

To restart it:

```bash
sudo systemctl start RaspiKiosk.service
```

## Optional: Block Social Media

To redirect users away from social media sites, load the included Chrome extension:

1. Stop the kiosk service:
   ```bash
   sudo systemctl stop RaspiKiosk.service
   ```

2. Create the extension directory:
   ```bash
   sudo mkdir /home/$USER/Social_Redirect/
   ```

3. Copy `background.js` and `manifest.json` into that directory. Edit `background.js` to set your desired redirect URL and add or remove domains from the block list.

4. Open Chromium, go to the extensions page, enable developer mode, and click **Load unpacked**. Select `/home/$USER/Social_Redirect/`.

5. Disable developer mode, then restart the service:
   ```bash
   sudo systemctl start RaspiKiosk.service
   ```

## Project Structure

```
RaspiKiosk/
├── RaspiKiosk.sh            # Main kiosk script
├── RaspiKiosk.service       # systemd service file
├── InstallPrerequisites.sh   # Dependency installer
├── Social_Redirect/
│   ├── background.js         # Chrome extension logic
│   └── manifest.json         # Chrome extension manifest
└── README.md
```

## Tech Stack

- [Chromium](https://www.chromium.org/) — kiosk browser
- [systemd](https://systemd.io/) — service management and autostart
- [xdotool](https://github.com/jordansissel/xdotool) — keyboard simulation for idle redirect
- [unclutter](https://github.com/Airblader/unclutter-xfixes) — cursor hiding
- [xprintidle](https://github.com/g0hl1n/xprintidle) — idle time detection
- Chrome Extension (Manifest V3) — social media redirect

## License

MIT
