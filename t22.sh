. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
agave 4.3.2
for p in program confidential/elgamal-registry; do want "sbf-$(basename $p)" pass cargo build-sbf --manifest-path $p/Cargo.toml; done
want install pass bash -c 'cd clients/js && pnpm install'
t() { (cd clients/js && pnpm exec vitest run test/createToken.test.ts); }
# red: the branch's test against main's sources (validator needed)
git checkout -q HEAD~1 -- clients/js/src
./scripts/restart-test-validator.sh > /tmp/val.log 2>&1 || tail -20 /tmp/val.log
want t22-before fail t; grep -E '✓|✗|×|Tests ' /tmp/t22-before.log | head -20
git checkout -q HEAD -- clients/js/src
want t22-after pass t
pkill -f solana-test-validator; sleep 2
want lint pass make lint-js-clients-js
want format pass make format-check-js-clients-js
want suite pass make test-js-clients-js
grep -E 'Test Files|Tests ' /tmp/suite.log
finish
