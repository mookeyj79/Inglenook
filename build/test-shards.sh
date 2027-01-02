#!/bin/sh
# Runs all of build/test.ps1 in up to three shards at once: about a third of the
# time. Fewer on a machine with fewer cores. The pre-commit hook, prek and CI use it.
# Each shard's output is printed whole, in order. Exits 1 if any shard fails.
#
#   sh build/test-shards.sh

here=$(cd "$(dirname "$0")" && pwd)
cores=$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null || echo 2)
count=3
if [ "$cores" -lt "$count" ]; then count=$cores; fi

logs=$(mktemp -d) || exit 1
pids=
stop() { for p in $pids; do kill "$p" 2>/dev/null; done; exit 130; }
trap 'rm -rf "$logs"' EXIT
trap stop INT TERM

i=1
while [ "$i" -le "$count" ]; do
    pwsh -NoProfile -File "$here/test.ps1" -Shard "$i/$count" >"$logs/$i" 2>&1 </dev/null &
    pids="$pids $!"
    i=$((i + 1))
done

failed=
i=1
for p in $pids; do
    wait "$p" || failed="$failed $i/$count"
    echo "Test shard $i/$count:"
    cat "$logs/$i"
    i=$((i + 1))
done
if [ -n "$failed" ]; then
    echo "Failed shards:$failed. Run one again with: pwsh build/test.ps1 -Shard <part>/$count" >&2
    exit 1
fi
