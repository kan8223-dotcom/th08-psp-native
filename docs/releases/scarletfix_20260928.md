# v0.4.1 / Scarlet Team demo synchronization fix

Public BUILD_ID: `r249T-scarletfix-nolog-20260928`.
This maintenance release starts from public v0.4.0 (r249 native GE / MECC
audio). It retains that release's rendering, audio and safety configuration.

## Change

`SpawnRandomizedShot` (mapped address `0x004501b0`, shot callback 7) now uses
`GetRandomF32Signed()` for the focused shot angle instead of `GetRandomF32()`.
The signed range is -1 to 1; the old unsigned range was 0 to 1. The same
supplied correction is included in `src/Player.cpp` and
`src/PlayerOptionProbe.cpp`. There are no other game-source changes.

The correction addresses Scarlet Team (Sakuya/Remilia) demo `demorpy3`
desynchronization. Prior validation supplied with the fix reported all 6,115
frames matching the original in an x86 Android emulator, with the other three
demos unchanged. That is prior evidence from another build, not a PSP run
performed for this publication or an original-executable matching claim.

## Public configuration and rebuild

```sh
JOBS=8 bash tools/build_go_scarletfix_release_20260928.sh
```

The recipe cleans by default. Diagnostic logs and CPU usage graphs are OFF
(`TH08_PSP_LOGGING=0`, `TH08_PSP_USAGE_METER=0`); normal DEBUG0 and the existing
runtime-telemetry/replay-audit OFF settings are inherited from v0.4.0.
Normal game FPS, saves and replay saving remain enabled. MECC boot checks,
fallback and safe-stop handling remain enabled. Private development builds
and the hardware installation are not changed by this release.

The exact public binary is hardware-unverified. No PSP demo completion or
frame-by-frame synchronization result is claimed for this new product.
The private original executable is unavailable in this publication checkout;
no VC7/reccmp comparison or aggregate exactness update is included.

The clean PSP build, newlib heap ABI check and MECC ELF/PBP import/export and
embedded-PRX checks pass. The resulting EBOOT is 5,308,060 bytes; SHA-256:
`1aea968c07e2a60bee36957646e0368e4517cb9ce273be375494e0e749eb6d90`.
The build log confirms logging OFF and no CPU-meter enable definition.
Target-independent CI reaches the existing documentation failure:
`README.upstream.md: missing local link target: .github/workflows/portable-linux.yml`.
The earlier CI checks and `git diff --check` pass. This publication adds no
new runtime test result to the historical r249 evidence.

## Distribution

The release provides `EBOOT.PBP`, `TH08PSP-Go-v0.4.1-scarletfix.zip`, license
texts, SHA-256 checksums and the corresponding LGPL pthread-embedded source.
Original game archives, Microsoft fonts, saves, replays and device logs are
excluded. Installation and dependency/relink instructions from
[the r249 publication](r249_20260922.md) still apply. PSP Go is the target;
other 64 MiB PSP models remain unverified and PSP-1000 is unsupported.
