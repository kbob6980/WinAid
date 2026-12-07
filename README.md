# WinAid

A lightweight, menu-driven Windows maintenance and troubleshooting toolkit in a single batch script.

WinAid puts common built-in Windows commands and a few PowerShell one-liners behind a simple text menu. There is nothing to install and there is no GUI overhead, so it stays usable even on a badly lagging PC.

**Version:** 0.5.4

## Requirements

- Windows 10 or 11
- Administrator rights (WinAid asks for elevation on startup)
- PowerShell (included with Windows)

## Getting started

1. Download the repository (**Code > Download ZIP**) and extract it, or clone it.
2. Keep the folder structure intact. TURBO mode needs the `scripts` folder next to the main script:

   ```
   WinAid/
   ├── WinAid_0.5.4.bat
   └── scripts/
       ├── WinAid_anim.bat
       └── turbo.bat
   ```

3. Double-click `WinAid_0.5.4.bat` and accept the UAC prompt.
4. Type the number of an option and press Enter. `0` goes back or exits.

## Features

### 1. System Diagnostics

| Option | Action |
|---|---|
| SFC | Scans and repairs system files (`sfc /scannow`) |
| DISM | Repairs the Windows image, then runs SFC |
| CHKDSK | Online scan of drive C:, no reboot needed |
| Systeminfo | Shows hardware and OS details |
| Event Log | Shows the 20 latest critical and error events from the System log |
| RAM Diagnostics | Opens Windows Memory Diagnostic (needs a reboot) |

### 2. Network

| Option | Action |
|---|---|
| Network stack reset | Flushes DNS and resets Winsock and TCP/IP |
| ipconfig | Shows full adapter configuration |
| Ping / Traceroute | Tests connectivity to `8.8.8.8` |
| Open ports | Lists connections and listening ports with process IDs |
| Wireless info | Shows the Wi-Fi interface and saved profiles |

### 3. Energy / Battery

- Generate a battery report on the Desktop
- Generate an energy report on the Desktop
- List what is preventing the PC from sleeping
- Disable hibernation

### 4. Cleaning / Optimisation

- Clean up old Windows Update components
- Delete temporary files and run Disk Cleanup
- Restart Explorer

### 5. Services / Processes

- Restart the print spooler
- Restart Windows Update and BITS
- List processes, drivers and logged-on users
- Force a Group Policy update
- Disable the Compatibility Appraiser telemetry task
- Disable Xbox services (also disables the Windows Insider and DiagTrack telemetry services)

### 9. TURBO

Runs the most useful tasks in one go:

1. Clean temporary files
2. Disable Xbox services
3. Disable Windows telemetry
4. Check the system image (DISM)
5. Check system file integrity (SFC)
6. Refresh DNS
7. Update Group Policies
8. Disable hibernation

## Before you run it

WinAid runs with administrator rights and changes system settings. Read the script first, and create a restore point if the machine matters.

- **Temporary file cleanup** deletes the temp files of **all users**. Close running programs and installers first.
- **Network stack reset** can remove custom settings such as a static IP. Reboot afterwards.
- **Disabling hibernation** also disables Fast Startup. To undo it: `powercfg -h on`
- **Disabling Xbox services** can break Xbox app sign-in, Game Pass, cloud saves and some controller features.
- **Disabled services stay disabled** after WinAid closes. To re-enable one: `sc config <ServiceName> start= demand` (use `start= auto` for DiagTrack).
- On **work or school PCs**, check with your IT department first.

## Disclaimer

This tool is provided as is, without any warranty. Use it at your own risk.

## Author

Jakub Bobkowski
