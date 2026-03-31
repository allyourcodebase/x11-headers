#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Fetching latest revisions..."

XKBCOMMON_REV=$(git ls-remote https://github.com/xkbcommon/libxkbcommon.git HEAD | cut -f1)
echo "  XKBCOMMON_REV=$XKBCOMMON_REV"

XLIB_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libx11.git HEAD | cut -f1)
echo "  XLIB_REV=$XLIB_REV"

XCURSOR_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxcursor.git HEAD | cut -f1)
echo "  XCURSOR_REV=$XCURSOR_REV"

XRANDR_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxrandr.git HEAD | cut -f1)
echo "  XRANDR_REV=$XRANDR_REV"

XFIXES_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxfixes.git HEAD | cut -f1)
echo "  XFIXES_REV=$XFIXES_REV"

XRENDER_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxrender.git HEAD | cut -f1)
echo "  XRENDER_REV=$XRENDER_REV"

XINERAMA_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxinerama.git HEAD | cut -f1)
echo "  XINERAMA_REV=$XINERAMA_REV"

XI_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxi.git HEAD | cut -f1)
echo "  XI_REV=$XI_REV"

XSCRNSAVER_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxscrnsaver.git HEAD | cut -f1)
echo "  XSCRNSAVER_REV=$XSCRNSAVER_REV"

XEXT_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxext.git HEAD | cut -f1)
echo "  XEXT_REV=$XEXT_REV"

XORGPROTO_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/proto/xorgproto.git HEAD | cut -f1)
echo "  XORGPROTO_REV=$XORGPROTO_REV"

XCBPROTO_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/proto/xcbproto.git HEAD | cut -f1)
echo "  XCBPROTO_REV=$XCBPROTO_REV"

XCB_REV=$(git ls-remote https://gitlab.freedesktop.org/xorg/lib/libxcb.git HEAD | cut -f1)
echo "  XCB_REV=$XCB_REV"

sed -i.bak \
    -e "s|^XKBCOMMON_REV=.*|XKBCOMMON_REV=$XKBCOMMON_REV|" \
    -e "s|^XLIB_REV=.*|XLIB_REV=$XLIB_REV|" \
    -e "s|^XCURSOR_REV=.*|XCURSOR_REV=$XCURSOR_REV|" \
    -e "s|^XRANDR_REV=.*|XRANDR_REV=$XRANDR_REV|" \
    -e "s|^XFIXES_REV=.*|XFIXES_REV=$XFIXES_REV|" \
    -e "s|^XRENDER_REV=.*|XRENDER_REV=$XRENDER_REV|" \
    -e "s|^XINERAMA_REV=.*|XINERAMA_REV=$XINERAMA_REV|" \
    -e "s|^XI_REV=.*|XI_REV=$XI_REV|" \
    -e "s|^XSCRNSAVER_REV=.*|XSCRNSAVER_REV=$XSCRNSAVER_REV|" \
    -e "s|^XEXT_REV=.*|XEXT_REV=$XEXT_REV|" \
    -e "s|^XORGPROTO_REV=.*|XORGPROTO_REV=$XORGPROTO_REV|" \
    -e "s|^XCBPROTO_REV=.*|XCBPROTO_REV=$XCBPROTO_REV|" \
    -e "s|^XCB_REV=.*|XCB_REV=$XCB_REV|" \
    generate.sh && rm -f generate.sh.bak

echo "Updated generate.sh. Run ./generate.sh to regenerate."
