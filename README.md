# LibreBar

A native Mac menu bar display for LibreLinkUp glucose readings. No Dock icon, web server, analytics, or external dependencies.

**[Download LibreBar 0.4.0 for Mac](https://github.com/tcullum/LibreBar/releases/download/v0.4.0/LibreBar-0.4.0.dmg)** · macOS 13 or later · Apple silicon and Intel

Open the signed, Apple-notarized disk image and drag LibreBar to Applications. Eject the disk image, quit any earlier copy of LibreBar, then open LibreBar from Applications. [Connect your follower account](#connect-to-librelinkup).

**Unofficial personal project.** Not affiliated with, endorsed by, or supported by Abbott. This uses an undocumented API that may change or stop working. Use the official Libre app for treatment decisions and alarms; LibreBar is a convenience display.

## Menu bar

The number and rounded square share the color of your current range. The transparent arrow shows the trend. A reading can be in range while rising or falling.

| Below target | In range | Above target |
| :---: | :---: | :---: |
| ![Red 63 with a falling arrow](docs/menu-low.png) | ![Green 108 with a steady arrow](docs/menu-target.png) | ![Yellow 203 with a rising arrow](docs/menu-high.png) |

These screenshots use simulated readings in mg/dL. Both ends of the graph’s green band count as in range. If LibreLinkUp supplies no trend, LibreBar shows just the colored number.

## History graph

Click the menu bar reading to open the last 12 hours. The green band follows the target range shared by LibreLinkUp; “Glucose In Range” appears when the current value is inside it.

The same simulated 12 hours are shown below in both units.

| Light appearance · mg/dL | Dark appearance · mmol/L |
| --- | --- |
| ![12-hour history in light appearance with a highlighted 70–180 mg/dL range](docs/history-light.png) | ![12-hour history in dark appearance with a highlighted 3.9–10.0 mmol/L range](docs/history-dark-mmol.png) |


## Connect to LibreLinkUp

1. Use a LibreLinkUp follower account. In your Libre sensor app, open Connected Apps → LibreLinkUp and invite that account. In the official LibreLinkUp app, accept the invitation, finish email verification, and accept any required terms.
2. Enter that follower account’s email and password in LibreBar Settings and click Save & Connect.
3. If the account follows multiple people, choose your name in the menu bar menu.

The menu bar shows the glucose value and trend arrow. Click it to open a graph of the last 12 hours, with the current reading, timestamp, Refresh, and Settings. Options contains units, connection selection, login settings, and Quit. The graph highlights the connection’s `targetLow`–`targetHigh` range from LibreLinkUp and shows “Glucose In Range” when the latest value falls within it (inclusive). Missing or invalid targets use a clearly labeled 70–180 mg/dL default. Both the band and label follow the selected display units. These are target glucose values, not alarm thresholds. Close the panel with its close button, Escape, a second click on the menu bar reading, or a click outside. History is fetched from LibreLinkUp and stays in memory; missing periods are left as gaps, and fewer than 12 hours may be available. Choose Show mmol/L if preferred; the default is mg/dL. It refreshes every minute while the Mac is awake and after waking. A warning symbol indicates a reading older than five minutes or an unknown/invalid timestamp. If a refresh fails, the previous reading remains visible and its timestamp continues to age; open the menu to see the error.

Launch at Login is optional and starts off. Choose a permanent location for the app before enabling it. macOS may require approval in System Settings → General → Login Items. Login launch has not been verified across a restart.

## Privacy

Credentials are stored in macOS Keychain. Requests go only to Abbott’s LibreLinkUp service, including its regional endpoints. Tokens and glucose readings stay in memory. Only unit preference and selected connection ID are stored in app preferences. Sign Out removes the saved credentials. No credentials or glucose history are included in this repository. Do not post credentials, access tokens, or personal glucose data in issues.

## Limits

This is an unofficial convenience display using an undocumented API, which Abbott can change. It is not a treatment or alarm device. Continue using the official Libre app for treatment decisions and alarms. Live authentication and glucose retrieval were confirmed by the original user. Other account regions have not been independently tested. Unknown timestamps are flagged rather than assumed current.

## Source and checks

To build locally, install Apple’s command-line tools with `xcode-select --install`, then run

```sh
git clone https://github.com/tcullum/LibreBar.git
cd LibreBar
./build.sh
open build/LibreBar.app
```

The build runs the built-in tests and signs the app locally. Quit any running copy before opening your build. Use `./package.sh` to create a universal disk image in `build/`. To sign a distribution build, set `SIGN_IDENTITY` to your Developer ID Application certificate fingerprint. Submit the signed disk image for notarization and staple the ticket separately.

The universal build was tested on Apple silicon. Intel and the oldest supported macOS version have not been tested on hardware.

API references:
- https://www.librelinkup.com/
- https://github.com/smpurkis/libre-linkup-py
- https://github.com/timoschlueter/nightscout-librelink-up

No third-party client code or runtime is bundled.

## Support and contributions

This is a personal project with community support and no uptime or maintenance guarantee. Bug reports and pull requests are welcome. For connection problems, check that the official LibreLinkUp app shows your readings first. Include your macOS version and a redacted error description when reporting an issue.

## License

[MIT](LICENSE). FreeStyle, Libre, LibreLinkUp, and related marks belong to Abbott. The license covers this project’s code, not Abbott’s services or trademarks.
