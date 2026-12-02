#!/usr/bin/env bash
# Replaces the system libcaca in a Steam Runtime (sniper) SDK container with a
# build that has no terminal drivers, so libmpv no longer drags in ncurses.
#
#   tool/steamrt_libcaca_no_tty.sh        # as root, inside the sniper SDK
#
# Run before tool/bundle_linux_libmpv.sh; the bundle then copies this libcaca.
#
# Why: Debian's libmpv1 links libcaca (mpv's ASCII-art video output, which the
# game never uses — mpv plays audio only), and libcaca links libncursesw →
# libtinfo. Inside pressure-vessel libtinfo.so.6 is often the HOST's copy,
# pulled in as a dependency of Mesa's LLVM. Debian's libncursesw wants
# libtinfo's NCURSES6_TINFO_6.2.current symbol version, which e.g. openSUSE's
# libtinfo does not define, so dlopen(libmpv) fails and the game runs mute.
# libmpv is linked BIND_NOW, so libcaca cannot simply be dropped from it.
#
# Built from the Debian source of the installed version (security patches
# included) with every output driver off. ABI-wise it is the same libcaca.so.0
# minus the driver install hooks (ncurses_install, slang_install, …), none of
# which libmpv calls — checked below rather than trusted.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

LIBDIR=/usr/lib/x86_64-linux-gnu
[ -f "$LIBDIR/libcaca.so.0" ] || { echo "libcaca.so.0 not installed — apt-get install libmpv1 first" >&2; exit 1; }
command -v dpkg-source >/dev/null || apt-get install -y -qq dpkg-dev >/dev/null

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
apt-get source -qq libcaca >/dev/null
cd libcaca-*/

./configure -q --prefix=/usr --libdir="$LIBDIR" --disable-static \
  --disable-ncurses --disable-slang --disable-x11 --disable-gl --disable-cocoa \
  --disable-network --disable-vga --disable-win32 --disable-conio \
  --disable-csharp --disable-java --disable-cxx --disable-python --disable-ruby \
  --disable-imlib2 --disable-doc >/dev/null 2>&1
make -s -j"$(nproc)" -C caca >/dev/null 2>&1

NEW=caca/.libs/libcaca.so.0
if readelf -d "$NEW" | grep -E 'NEEDED.*lib(ncurses|tinfo|slang|X11|GL)'; then
  echo "libcaca still links a terminal/X driver library" >&2; exit 1
fi
# Every libcaca symbol libmpv imports must still be defined.
missing="$(comm -23 \
  <(nm -D --undefined-only "$(ldconfig -p | awk '/libmpv\.so\.[0-9]+/ && !f {print $NF; f = 1}')" | awk '/caca/ {print $2}' | sed 's/@.*//' | sort -u) \
  <(nm -D --defined-only "$NEW" | awk '{print $3}' | sed 's/@.*//' | sort -u))"
[ -z "$missing" ] || { echo "rebuilt libcaca lacks symbols libmpv uses:" >&2; echo "$missing" >&2; exit 1; }

install -m 0644 "$(readlink -f "$NEW")" "$(readlink -f "$LIBDIR/libcaca.so.0")"
ldconfig
echo "libcaca without terminal drivers installed: $(readlink -f "$LIBDIR/libcaca.so.0")"
