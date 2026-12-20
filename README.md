# Ember Launcher 1.1.0

Run Ember-Setup.msi for a standard per-user Windows installation with a Start menu shortcut. Or run Ember.exe directly. Both builds are self-contained and unsigned for 64-bit Windows 10 or 11. The WPF interface uses C# and .NET. A bundled Python worker handles Minecraft installation, Java selection and Modrinth downloads. Both editions share the same data directory. Close the old version before opening a new one.

## Start playing

1. Open Accounts to add a local player name, or use Player. Changing the name changes the offline player ID. Some worlds and servers store inventories by that ID.
2. In Library, use the Fabric Survival or Vanilla preset, or choose New instance. Select a release, loader, build and memory limit. Game files download when you first launch. Automatic keeps the build selected at first installation.
3. In Mods, choose a modded instance. Search Modrinth by pressing Enter. Install downloads a compatible JAR and required dependencies, verifies SHA-512 and saves them to that instance. Choose Installed to disable, enable or remove JARs. Only install mods you trust. Mods run as programs on your computer. Required dependency metadata cannot guarantee that mods work together.
4. Launch from the library. After installation you can launch from the cache offline with a local profile. Online services inside the game may still try to connect. Local profiles support single-player and servers that accept offline players.

## Modpacks

Open Modpacks, filter by game or loader and choose Install. Select the pack release and whether to include optional client files. Each install creates a new instance and leaves your other instances alone. To import a local pack, drop one .mrpack onto the window or choose Import .mrpack. Numbered releases and the five supported loader choices are recognized. Client overrides take precedence and server-only files are skipped. Pack downloads are restricted to supported hosts and checked against their listed hashes.

Use the export icon next to Launch or the three-dot menu to save a standard .mrpack file. Ember links enabled JARs and resource and shader ZIPs to Modrinth when available. Select the local file option to include unlisted JARs and ZIPs as overrides if you have permission to share them. Optional config export includes config, defaultconfigs, kubejs, scripts and global_packs. Review these folders for secrets before sharing. This export is for sharing mods, not a full backup. It excludes worlds, screenshots, logs, player options and accounts.

## Microsoft accounts

In Accounts choose Set up. Enter the public application ID of a Microsoft desktop app with personal account support and access to Minecraft Services. Use http://localhost as its desktop redirect URI. Do not supply a client secret. Once configured, select Sign in and use your browser. Ember checks for a Java profile. Microsoft sign-in needs a network connection. A Windows user-protected MSAL cache supports sign-in refresh. Sign out using the remove button. The application ID is configured locally and is not included in this build.

## Themes and updates

Settings offers Campfire, Evergreen, Twilight and Glacier. Updates checks the public [Ember releases](https://github.com/svevvenonetwoo72/ember/releases). Stable release tags should use versions like v1.1.0. The app opens GitHub for manual downloads. It does not upload packages or install updates automatically.

## Files and recovery

Ember uses %LOCALAPPDATA%\EmberLauncher. It leaves other launchers and .minecraft alone. Settings opens the data folder. Back up the whole folder while the game and launcher are closed. Each instance folder contains saves, options, mods, screenshots and logs. The shared base folder holds game files and Java runtimes.

The three-dot menu opens instance settings, the game log and Repair files. Repair needs internet access. Archive moves an instance out of the library without deleting saves. Restore it in Settings. Removed JARs go into removed-mods. If a modded instance stops starting, disable recently added mods, check ember-game.log and try again.

## Source and build

Extract this archive and run Build.ps1 in PowerShell with the .NET 9 SDK on Windows. Use Build.ps1 -Installer to build both the executable and the MSI with WiX 5.0.2. The script updates bridge.py and packs.py in worker.zip and writes the app to dist. The build downloads required .NET packages from NuGet. The worker contains the Windows x64 CPython 3.13.9 embeddable distribution, minecraft-launcher-lib 8.0, requests and dependencies, with license notices. Unzip worker.zip to inspect it. The source PNGs and icon are included. To regenerate the artwork, use Node 24 to run src/art.cjs.

The app uses Mojang version metadata and the upstream loader services. Versions and loader availability change. Launch tests used Minecraft Java 1.21.1 with Vanilla, Fabric 0.20.1 with Sodium, Forge 52.1.22, NeoForge 21.1.268 and Quilt 0.30.2. Tests covered startup and rendering, not gameplay or multiplayer.

- [minecraft-launcher-lib](https://minecraft-launcher-lib.readthedocs.io/en/latest/tutorial/install_mod_loader.html)
- [Modrinth API](https://docs.modrinth.com/api/operations/searchprojects/)

Independent launcher. Unaffiliated with Mojang or Microsoft. No game files or mods are distributed in this archive.
