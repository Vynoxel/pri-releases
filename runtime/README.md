# PC runtime (Windows games) built into Pri Player

Runs Windows (x86/x64) games — mainly Unity PC builds — inside Pri Player, using Wine + Box64.
It is **Winlator 10.1.0** by brunodev85 (https://github.com/brunodev85/winlator), licensed **LGPL-2.1**,
built as a library module of Pri Player with the changes in `pri.patch`. 10.1.0 is the last Winlator release
whose app source is public.

## Changes from Winlator 10.1.0 (`pri.patch`)
- `PriLaunchActivity`: Pri Player starts a game with extras `exe_path` (required), `title`, `exec_args`. On first
  use it unpacks the system files and creates a "Pri Player" container (Box64 preset Stability), then maps the game
  folder to drive `G:`, writes a desktop shortcut (Unity games get `-force-gfx-direct`) and opens the game.
- The 166 MB system image (`imagefs.txz`) is no longer in the APK: Pri Player downloads it on demand from the
  upstream release (checked by SHA-256) to `files/runtimes/pc/imagefs.txz`, and `ImageFsInstaller` unpacks it
  from there, then deletes the archive.
- Built as an Android library: no launcher icon of its own (Pri Player › Cài đặt › PC / Unity opens the Winlator
  screens), no application attributes or launcher icons (they would replace Pri Player's), data paths follow Pri
  Player's package, its `logo` drawable is renamed so it does not replace Pri Player's.
- Build fixes: adds AOSP's `native_handle.h` (missing upstream); drops `MIDIHandler.java`, an unused file in the
  10.1.0 tag that does not compile.

## Build
`./prepare.sh` once (downloads Winlator 10.1.0 + the pinned OpenXR-SDK and applies the patch), then build Pri
Player normally. Needs Android SDK + NDK 22.1.7171670 + CMake 3.22.1 + platform 30. Without the prepared module,
Pri Player still builds, just without the PC runtime.

## License
Winlator and this modified version: LGPL-2.1 (see upstream `LICENSE`). Wine, Box64, Mesa, DXVK and the other
bundled components keep their own licenses (see upstream README credits). Anyone receiving the APK must be able
to get this source: publish this folder together with any APK you distribute.
