# ECM Launcher

ECM Launcher is a lightweight Python launcher for Minecraft Java Edition. It manages instances, Fabric and other loaders, Java runtimes, Modrinth downloads, offline profiles, and Microsoft browser sign-in.

## Run from source

```sh
python -m pip install -r requirements.txt
python main.py
```

On Windows, run `builder.bat` to build the launcher (`release/ECMLauncher.exe`) and the separate setup app (`release/ECM262Setup.exe`). The one-file executables embed the ECM logos and bundled client mod JARs. On Linux, `./run.sh` starts the launcher and `./builder.sh` builds `release/ECMLauncher`.

## Microsoft accounts

Microsoft sign-in opens the system browser and returns through a temporary localhost callback using PKCE. It does not collect your password or use a client secret. Microsoft requires a public-client application ID with Minecraft Java access; enter it in **Accounts**. Saved refresh tokens go into the operating system keyring, not the launcher JSON config. Offline profiles remain available.

## Skins and capes

Choose PNGs in **Skins & Capes**. Skins must be 64×64 or 64×32; capes must be 64×32. The launcher bundles CustomSkinLoader Universal 15.1, a client-only GPL-3.0 mod verified for Fabric on Minecraft 26.2. Use **Install** to add it to one selected compatible instance; the launcher never installs it to a server. On launch, the selected images are copied into CustomSkinLoader's local paths under that instance: `CustomSkinLoader/LocalSkin/skins/<username>.png` and `CustomSkinLoader/LocalSkin/capes/<username>.png`. This also works for offline single-player profiles. Images stay local and are not uploaded or sent to other players. The bundled JAR's GPL license and corresponding source archive are in `client-mods/`.

## Bundled 26.2 fullbright

**Mods → ECM Client → Fullbright** installs Resource Gamma Util 2.0.0 and, if needed, Fabric API 0.161.1 into the selected Fabric 26.2 instance. Existing compatible Fabric API builds are reused; duplicate or incompatible API installations are rejected rather than overwritten. Fullbright is client-only; it does not send extra packets or change server behavior. Press H in-game to toggle it, or change the key in Controls. Fabric API is left installed when fullbright is removed because other mods may need it.

The Resource Gamma Util JAR is third-party software under MIT; Fabric API is under Apache-2.0. Their notices are included in `client-mods/`.

## Fabric 26.2 offline installer

The standalone `release/ECM262Setup.exe` embeds a complete Windows x64 Fabric 26.2 offline bundle: Minecraft/Fabric metadata, libraries, assets, Java 25, ECMClient 1.0.0, its embedded Sodium and Mod Menu, Fabric API, CustomSkinLoader, fullbright, and the selected performance modules (Lithium, FerriteCore, Entity Culling, ImmediatelyFast, Dynamic FPS and Krypton when available for this release). It installs the offline account `Ecmbro_yt` with the supplied local skin and cape. Run the EXE on the offline PC and choose **Install offline 26.2**; no initial network download or separate JAR/ZIP is needed. The payload is compressed into the one-file executable. The import/export controls remain available for backups and transfers. Extra user-selected mods are not automatically included in the embedded payload and must be bundled separately.

The setup uses only client-side mods and does not provide server packet changes or server boosting. The ECMClient mod metadata declares Minecraft `~26.2`, Java `>=25`, Fabric Loader `>=0.19.3`, Fabric API, and a client environment. This EXE contains Windows x64 runtime files; it is not a Linux, macOS, or Windows ARM installer.

The supplied ECMClient JAR identifies itself as client-only, Minecraft `~26.2`, Java `>=25`, Fabric Loader `>=0.19.3`, Fabric API dependent, and GPL-3.0-or-later. Its embedded GPL license is included as `client-mods/LICENSE_ECMCLIENT.txt`. The attachment did not contain corresponding source code; that source must be provided for a compliant downstream binary distribution. The JAR metadata has placeholder contact/source URLs, so no external project provenance has been verified.

The launcher UI uses a high-contrast light palette and plays a system click cue for actionable buttons. The provided ECMClient JAR is included, but its source project and any other separately-developed ECM mods were not present in the workspace; additional Fabric JARs can be selected in the standalone setup. Custom title/loading screens and packet changes are not part of this source archive; there are no packet hacks or server-boosting behavior.

## Data folder

On Windows, launcher-managed data is stored in `%APPDATA%\.ecmbro` whether run from source or as a packaged executable. On Linux/macOS, source builds use `~/.ecmbro` and packaged builds use a `.ecmbro` folder beside the launcher. Override the location with `ECM_HOME`.

## Shared data across instances

Saves, screenshots, resource packs, shader packs and the skin library are kept once, under `.ecmbro/shared/`, and every instance points at that single copy instead of keeping its own. Creating, duplicating or launching an instance links its `saves`/`screenshots`/`resourcepacks`/`shaderpacks` folders into `shared/` automatically (an older instance's real folder is merged in, never deleted, the first time it is opened). **Settings → Shared across every instance** has shortcuts to each shared folder and a "Re-link all instances now" button that migrates every instance immediately instead of waiting for its next launch. Mods and per-instance config are *not* shared, since they depend on the loader and Minecraft version.

## Performance Pack

**Mods → Performance Pack** installs about 40 curated, open-source Fabric/Quilt performance mods (Sodium, Lithium, FerriteCore, Starlight, ModernFix, C2ME and friends) in one click. None of them change gameplay - just rendering, chunk loading, memory and networking. Installs run through a small thread pool so the downloads overlap instead of queueing one after another, and a mod with no build for the instance's Minecraft version/loader is skipped (noted, not fatal) instead of stopping the rest. The same page's "Remove" button takes the whole pack back out; any mod another feature still needs (e.g. Fabric API) is kept.
