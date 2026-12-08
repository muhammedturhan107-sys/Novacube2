# NOVA OS customization layer

This directory is reserved for NOVA OS product configuration, resource overlays, default settings and system-app integration.

The first milestone is an x86_64 emulator build. Custom product files will only be added after validating the exact product makefiles available in the selected AOSP release. This avoids committing speculative or non-buildable Android makefiles.

Planned components:
- NOVA branding and boot animation
- SystemUI/resource overlays
- Default wallpaper and launcher configuration
- NOVA system applications
- Reproducible emulator test configuration
