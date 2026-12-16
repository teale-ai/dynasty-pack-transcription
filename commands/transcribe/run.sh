#!/bin/sh
set -eu

unavailable() {
    printf '%s\n' 'unavailable' >&2
    exit 3
}

case ${GC_PACK_DIR-} in
    /*) client=$GC_PACK_DIR/bin/teale-infer ;;
    *) unavailable ;;
esac
[ -f "$client" ] && [ -r "$client" ] && [ -x /usr/bin/python3 ] || unavailable
exec /usr/bin/python3 -IS "$client" transcribe "$@"
