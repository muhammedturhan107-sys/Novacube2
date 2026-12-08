# NOVA OS

NOVA OS is an AOSP-based Android operating-system customization project.

## Current target
- First target: x86_64 Android Emulator image.
- Hardware target (later): Xiaomi Redmi 14C, exact variant and device codename to be verified before any device-specific work.
- Base: Google's Android Open Source Project (AOSP), using the `android-latest-release` manifest branch.

> This repository contains NOVA OS project configuration, documentation and helper scripts. It does **not** contain the full AOSP source tree or a compiled system image yet.

## Quick start
A full AOSP build requires a supported 64-bit Linux workstation, substantial RAM and hundreds of GB of free storage. It is not practical to compile the complete OS on the Redmi 14C itself.

See [docs/BUILD.md](docs/BUILD.md) before syncing sources.

## Project layout
- `scripts/`: build helper scripts
- `docs/`: setup, build and testing notes
- `nova/`: NOVA OS customization notes and future overlays

## Source
AOSP manifest: https://android.googlesource.com/platform/manifest

## License
NOVA OS-specific files in this repository are provided under Apache-2.0. AOSP components retain their respective upstream licenses.
