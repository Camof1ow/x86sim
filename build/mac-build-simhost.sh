#!/bin/sh
# Build host/simhost/simhost (macOS, runs inside Darling) on Linux (build/mac-env.sh)
# x86sim-arm64: aarch64 호스트에서는 Darling이 arm64 네이티브라 simhost도 arm64로 만든다(macOS arm64 최소 11.0)
. "$(dirname "$0")/mac-env.sh"
cd "$X/host/simhost"
case $(uname -m) in aarch64|arm64) ARCH="-arch arm64 -mmacosx-version-min=11.0" ;; *) ARCH="-arch x86_64 -mmacosx-version-min=10.15" ;; esac
mac "mkdir -p /tmp/simhost && cat > /tmp/simhost/simhost.c && cd /tmp/simhost && xcrun clang $ARCH -O1 -Wall -o simhost simhost.c >&2 && cat simhost" < simhost.c > simhost.new && mv simhost.new simhost && chmod +x simhost
