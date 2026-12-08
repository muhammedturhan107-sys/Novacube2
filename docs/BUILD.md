# Build NOVA OS (emulator target)

## Important requirements
AOSP builds require a supported 64-bit Linux environment (Ubuntu is the recommended starting point), a modern x86_64 CPU, at least 64 GB RAM recommended for a comfortable build, and roughly 400 GB of free disk space. A phone-only Termux environment is not a suitable full-build host.

## 1. Install AOSP prerequisites
Follow Google's current instructions exactly:
https://source.android.com/docs/setup/start/requirements

Install Google's `repo` tool as documented:
https://source.android.com/docs/setup/download

## 2. Download AOSP
Create a dedicated workspace with enough free storage, then run:

```bash
mkdir -p ~/novaos/aosp
cd ~/novaos/aosp
repo init -u https://android.googlesource.com/platform/manifest -b android-latest-release
repo sync -c -j8
```

The source download is very large. Do not start it on a metered or low-storage device.

## 3. Apply NOVA OS customizations
Keep this project repository separate from the AOSP checkout. NOVA-specific overlays and product configuration will be added here after the exact AOSP release and emulator product target are validated. Do not copy unverified device/vendor blobs into an emulator build.

## 4. Build an emulator image
From the AOSP checkout:

```bash
source build/envsetup.sh
lunch sdk_phone64_x86_64-userdebug
m -j"$(nproc)"
```

If the selected lunch target is unavailable in the chosen AOSP branch, inspect available targets with `lunch` and use the branch's documented x86_64 emulator target. Do not assume a build succeeded until the expected image artifacts exist.

## 5. Test
Use the Android Emulator from Android Studio or the emulator binary built/provided for the matching image. A normal browser-only Android emulator generally cannot import an arbitrary custom AOSP system image. A browser-hosted test service must explicitly support custom AVD images; verify this before uploading anything.

## Redmi 14C
The emulator image is not flashable to the Redmi 14C. A separate device bring-up requires verified device codename, bootloader and partition details, kernel sources, vendor blobs, device tree and a compatible recovery/flash process. Never flash the x86_64 emulator image to a phone.
