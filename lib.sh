# want NAME pass|fail CMD...  prints one RESULT line; `finish` fails the job if any expectation was not met
BAD=0
want() { local n=$1 w=$2 g; shift 2; echo "::group::$n"; if "$@" > "/tmp/$n.log" 2>&1; then g=pass; else g=fail; fi; tail -60 "/tmp/$n.log"; echo "::endgroup::"
  if [ $g = $w ]; then echo "RESULT ok $n: $g (expected)"; else echo "RESULT BAD $n: $g, expected $w"; BAD=1; fi; }
head_info() { echo "RESULT head $(git rev-parse HEAD) on base $(git rev-parse HEAD~1)"; }
agave() { sh -c "$(curl -sSfL https://release.anza.xyz/v$1/install)" > /tmp/agave.log 2>&1 || { tail -20 /tmp/agave.log; exit 1; }
  export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"; }
finish() { exit $BAD; }
