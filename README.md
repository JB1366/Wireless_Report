$\color{blue}{\Large\text{Wireless Report - available on AMTM!}}$<br>
**Developer:** JB_1366<br>
\
\
$\color{blue}{\Large\text{Overview}}$<br>
Wireless Report provides a comprehensive, sortable overview of your entire wireless network. It brings critical data to the forefront—such as real-time RSSI for node-connected devices—that is typically missing from the ASUS Network Map. Once installed, a dedicated tab is added to the Wireless menu in the ASUS WebGUI. This interface features interactive column headers for custom sorting and multi-view columns that allow you to toggle between data points like MAC/IP addresses and SSID/Wireless Interface.

$\color{blue}{\Large\text{The Motivation}}$<br>
I created this script to solve a specific gap in the ASUS WebGUI: the lack of real-time AiMesh node data. The absence of RSSI parameters on nodes was the primary motivation for this addon. By consolidating all wireless devices into a single, unified table, this report allows you to monitor your entire network at a glance. Because ASUS firmware can be slow to roam devices to the optimal router or node, this report provides the visibility needed to manually tune and optimize client connectivity much faster and more accurately.

$\color{blue}{\Large\text{Node Data Integration}}$<br>
The script now utilizes inline Browser/API data integration to seamlessly display data for AiMesh nodes.

$\color{blue}{\Large\text{Pro-Tip: Customizing Hostnames}}$<br>
To ensure your report shows clean Hostnames (e.g., "Living Room TV") rather than default device names, it is highly recommended to assign manual Hostnames for your frequent clients. You can do this in the LAN > DHCP Server tab, or within Network > Guest Network Pro > Advanced Settings for your specific guest networks.

$\color{blue}{\Large\text{Recommendation}}$<br>
Since your main router is running Merlin, consider using YazDHCP (available via amtm option j7). It provides a much more intuitive interface for managing assignments, supports easy import/export, and—most importantly—combines both Main and GNP assignments into a single, unified view. While not required for this script to function, it significantly improves the readability of your report.<br>

$\color{blue}{\Large\text{Signature Verification (Ed25519 + Post-Quantum)}}$<br>
Releases are dual-signed so the router can verify both authenticity and integrity before trusting a file:

  * Ed25519: Checked directly against the file bytes using OpenSSL pkeyutl -verify with a pinned public key and a 64-byte signature (SIG1).

  * Post-Quantum / SLH-DSA (base64 digest signature): Checked against the file's 64-character hex digest (with a trailing newline matching the signer) using a pinned public key and a single-line base64 signature (SIG2).

Pinned public keys and fingerprints are listed at the bottom of this README.
\
\
$\color{blue}{\Large\text{Install}}$<br>

$\color{blue}{\text{Step 1:}}$ Initiate the Installation.<br>
You can launch the installer using either of the following methods:

* $\color{green}{\text{Option A}}$ (Recommended): Open the amtm menu and simply type wr.<br>
* $\color{green}{\text{Option B}}$ (Manual SSH): Run the following command from your main router’s SSH terminal:

```
curl -sfL https://raw.githubusercontent.com/JB1366/Wireless_Report/main/wirelessreport.sh \
-o /tmp/wirelessreport.sh && sh /tmp/wirelessreport.sh install
```

Note that both methods only initiate the install screen, the installation is NOT COMPLETE at this point.<br>

![Instructions1](images/Instructions1.png)

$\color{blue}{\text{Step 2:}}$ Select option $\color{blue}{\text{(1)}}$ from the menu to begin.<br>
You only need to perform this full step during the initial setup and subsequent updates. The script will automatically perform the following:

* $\color{green}{\text{File Processing:}}$ Deploys and configures the core Wireless Report system files.
* $\color{green}{\text{Asus Menu Tab:}}$ Injects Wireless Report Tab into Wireless Menu.
* $\color{green}{\text{Confirmation:}}$ Displays a completion message once the script is successfully integrated.
* $\color{green}{\text{How-to:}}$ Displays how/where to view Report.

$\color{blue}{\text{Note:}}$ At this stage, Wireless Report is active and ready to view in your WebGUI. However, it is highly recommended to explore the Optional Configuration items in the menu before exiting.<br>
\
\
$\color{blue}{\Large\text{Optional Configuration:}}$<br>

$\color{green}{\text{Option (3):}}$ Set Date/Time: Toggle different date/time formats. Default is $\color{green}{\text{(1)}}$, if you do nothing.<br>

![Instructions2](images/Instructions2.png)<br>
\
\
$\color{green}{\text{Option (4):}}$ Set Device Nicknames: By default, the report uses your device model numbers (e.g., GT-BE98_PRO). Use this option to give your hardware friendly names (up to 25 characters).<br>

![Instructions3](images/Instructions3.png)<br>
\
\
$\color{green}{\text{Option (5):}}$ Set Device Colors: Customize individual device colors to suit your preference. By default, standard color coding is used.<br>

![Instructions12](images/Instructions12.png)<br>
\
\
$\color{green}{\text{Option (6):}}$ Sort Node Display Order: Customize how AiMesh nodes are arranged in the interface.<br>

![Instructions9](images/Instructions9.png)<br>
\
\
$\color{green}{\text{Option (7):}}$ Set Theme: Switch between Original, Darkmode, and Asus WebUI theme styles.

![Instructions13](images/Instructions13.png)<br>
\
\
$\color{green}{\text{Option (8):}}$ Set Report Options
 * $\color{blue}{\text{Toggle Runtime Tracking:}}$ Measures and displays the total duration of script scans across your router and nodes. Toggling this setting will also reset the execution counter.
 * $\color{blue}{\text{Toggle Wireless Backhaul:}}$ Toggles the visibility of dedicated node-to-router wireless backhaul links within the report tables.
 * $\color{blue}{\text{Configure Uptime Alert Pulse:}}$ Sets the frequency interval (Default: 15 mins, Max: 1440 mins) for checking and reporting system uptime fluctuations or heartbeat alerts.<br>
 * $\color{blue}{\text{Toggle IP Padding:}}$ Automatically aligns IP columns for a cleaner, unified dashboard layout across complex network setups. <br>
   * $\color{green}{\text{Disabled:}}$ 192.168.50.3 (Standard IP Display)
   * $\color{green}{\text{Last Octet Only:}}$ 192.168.50.003 (Pads Last Octet Only) (Default)
   * $\color{green}{\text{Last 2 Octets:}}$ 192.168.050.003 (Pads Last 2 Octets for Multi-Subnet Alignment)
 * $\color{blue}{\text{Toggle Node Hostname Display:}}$ Gives you full control over how mesh node identifiers look, allowing for an incredibly clean, unified text layout or distinct color-coded node tracking.<br>
   * $\color{green}{\text{Numbered Hostnames (Default):}}$ Hostnames remain a uniform, clean white while their tracking superscripts (sup) are color-coded to match their respective nodes.
   * $\color{green}{\text{Colored Hostnames:}}$ The entire hostname text dynamically takes on the color of its connected node. The tracking superscripts are seamlessly hidden using invisible styling, preserving your right-click table sorting perfectly without breaking the visual layout.<br>
 * $\color{blue}{\text{Toggle RSSI Tooltips:}}$ Hover over any RSSI value to display a trend indicator with your configured history (up to 20 readings).

![Instructions4](images/Instructions4.png)<br>
\
\
$\color{green}{\text{Option (9):}}$ Set Header/Menu Border Color: Customize the color of the UI logo and menu borders.<br>

![Instructions5](images/Instructions5.png)<br>
\
\
$\color{blue}{\Large\text{Viewing The Report}}$<br>
To access your data, navigate to Advanced Settings > Wireless in the ASUS WebGUI and select the Wireless Report tab on the far right.<br>
\
\
$\color{blue}{\Large\text{Key Features + Navigation}}$

* $\color{green}{\text{Unified Dashboard:}}$ View all connected clients across your entire mesh system in one place. The table includes Hostnames, IP/MAC Addresses, RSSI, RX/TX Rates, SSID/Interface, Band, and Client Uptime.
* $\color{green}{\text{Interactive Sorting:}}$ Click any column header (except IP and SSID) to sort data alphabetically or numerically.
* $\color{green}{\text{Device Summary:}}$ The header displays the Grand Total of connected devices, followed by a color-coded breakdown of exactly how many clients are on each specific Router or Node.
* $\color{green}{\text{Visual RSSI Cues:}}$ Connection quality is auto-graded and color-coded. Enable RSSI History Tooltips in the Set Options Menu to reveal a history of the last 5-20 user selected readings.

\
\
$\color{blue}{\Large\text{Pro-Tip: Alternate Views}}$<br>
Remember that your UI is interactive! You can toggle between IP vs. MAC and SSID vs. Interface by clicking the respective column headers to customize your view on the fly.<br>
\
\
$\color{blue}{\Large\text{Split View - Colored Hostnames - Dark Mode Theme}}$<br>

![Instructions6](images/Instructions6.png)<br>
\
\
$\color{blue}{\Large\text{Advanced Viewing + Interactive Features}}$<br>
Wireless Report is designed to be more than just a static table. Use these interactive elements to manage your network:
  * $\color{green}{\text{Version, Hash + Update Alerts:}}$ Hover your mouse over the "Wireless Report" header to instantly check your current script version and view file hash updates—when an update or hash change is available, the header text softly pulses twice to catch your eye. Additionally, the browser tab title displays the active Wireless Report version, dynamically appending an alert whenever a new version or hash update is detected.
  * $\color{green}{\text{Dynamic UI Modes:}}$ Choose how you view your data using the built-in button toggles:<br>
    * $\color{blue}{\text{Split View:}}$ A clean, vertical list of router and nodes.<br>
    * $\color{blue}{\text{All View:}}$ A consolidated view of every wireless client on the network.<br>
    * $\color{blue}{\text{Popout View:}}$ Launches a separate window for easier comparison between the Router and Nodes.
    * $\color{blue}{\text{Wide View:}}$ Expands existing views to full-page width for a wider horizontal layout.
    * $\color{blue}{\text{Full View:}}$ Expands the active view to fill the full screen or viewport for distraction-free
  * $\color{green}{\text{Visual Notifications:}}$<br>
    * $\color{blue}{\text{New Device Pulse:}}$ The entire row will pulse when a new device is first detected on the network.<br>
    * $\color{blue}{\text{Uptime Alert:}}$ Spot recent roaming or reconnections instantly with a pulsing indicator for new connections. The sensitivity threshold is now user-definable (default: 15 minutes).<br>
    * $\color{blue}{\text{Update Notification:}}$ Click update button to see if a newer version is available, allowing one-click updates.<br>
    * $\color{blue}{\text{Signature Verification:}}$ Hovering over the header displays a verification tooltip confirming the script's integrity and authenticity.
  * $\color{green}{\text{Custom Refresh Control:}}$ Use the built-in dropdown menu to adjust the Auto-Refresh Interval to suit your monitoring needs.
  * $\color{green}{\text{Node/All Devices Hostname Sorting:}}$ Right-click the Node/All Devices hostnames header to toggle numerical sorting - Nodes 1-3 vs. 3-1, All-Devices (router)1-3 vs. 3-1(router).
  * $\color{green}{\text{Column Sorting:}}$ Remembers column sort-state of all tables, between all refreshes.
  * $\color{green}{\text{Refresh Button Runtime:}}$ Hover your mouse over the "Refresh Button" to instantly check Average runtimes + Highest/Lowest runtimes.

\
\
$\color{blue}{\Large\text{New WebUI Options Button}}$<br>
A new **Options** button (gear icon) has been added to the right side of the main toolbar. Click it to toggle and customize the shown option buttons directly in the WebGUI—without needing to drop back into the SSH menu:

- $\color{green}{\text{Quick Toggles:}}$ Turn **Runtime**, **Backhaul**, and **RSSI Tooltips** on or off, adjust the **Uptime Pulse** interval, or launch **Popout View**.
- $\color{green}{\text{Display Controls:}}$ Switch **Hostname** styling, **IP Padding**, **Set Date & Time** format, and **Themes** from the bottom row dropdowns.

![Instructions15](images/Instructions15.png)<br>

$\color{blue}{\Large\text{Updates}}$<br>
You can update Wireless Report using one of the following two methods:

$\color{green}{\text{Method A:}}$ Via amtm (Recommended)
   * Open the amtm menu.
   * Type wr and select Option (1).
   * Once the update completes, press (e) to exit.

$\color{green}{\text{Method B:}}$ Via SSH (Manual)
Run the installation command directly from your terminal:
```
sh /jffs/addons/wireless_report/wirelessreport.sh install
```
\
\
$\color{blue}{\Large\text{Alias}}$ <br>
Command Shortcut (Alias)<br>
alias 'wr' is automatically created on new installs.<br>
Typing wr from any location in the SSH terminal will launch the installer.

\
\
$\color{blue}{\Large\text{Uninstall}}$<br>
If you need to remove Wireless Report, you can do so through the installer menu. Both methods below will strip the script files and remove the WebGUI tab.

$\color{green}{\text{Method A:}}$ Via amtm<br>
   * Open the amtm menu and type wr.<br>
   * Select Option (2) to perform the uninstall.<br>
   * Once the files are removed, the script will return to the installation menu. Press (e) to exit back to amtm.

$\color{green}{\text{Method B:}}$ Via SSH<br>
   * Run the installation command (or your custom wr alias) to enter the setup menu:

```
sh /jffs/addons/wireless_report/wirelessreport.sh install
```
   * Select Option (2) to uninstall the WR files.<br>
   * Once the cleanup is complete, press (e) to exit the terminal.<br><br>


$\color{blue}{\Large\text{Ed25519 public key/SHA-256 Fingerprint:}}$<br>
```
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEA+hxiLZ4OP2Lc7Pg2b7NJmcBrAFjqzo8HZ4x6d7paYNc=
-----END PUBLIC KEY-----

f5037924f528322bdce9cd02c9cc190089741839633fff04418259497726e5a3
```
\
\
$\color{blue}{\Large\text{Post-Quantum public key/SHA-256 Fingerprint:}}$<br>
```
-----BEGIN PUBLIC KEY-----
MDAwCwYJYIZIAWUDBAMUAyEABvpGr/LaoubJd1ctNtWDRiI6vfTS4f1uiSBfisZT
L78=
-----END PUBLIC KEY-----

06fa46aff2daa2e6c977572d36d58346223abdf4d2e1fd6e89205f8ac6532fbf
```
\
\
Wireless Report is free to use under the [GNU General Public License version GPL 3.0](LICENSE)<br>
\
\
If you have any questions, please feel free to post in this thread [Wireless Report @ SNB Forums](https://www.snbforums.com/threads/96861/latest)<br>
\
\
[![Donate](https://img.shields.io/badge/Donate-PayPal-blue.svg)](https://www.paypal.com/paypalme/JB1366) [Support the development of Wireless Report](https://www.paypal.com/paypalme/JB1366) [![Donate](https://img.shields.io/badge/Donate-PayPal-blue.svg)](https://www.paypal.com/paypalme/JB1366)<br>
\
\
[View Changelog](changelog.txt)
