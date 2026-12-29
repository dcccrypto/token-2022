. "$GITHUB_WORKSPACE/ci/lib.sh"; echo "RESULT head $(git rev-parse HEAD)"
M=$(git ls-remote https://github.com/anza-xyz/kit refs/heads/main | cut -f1); git fetch -q --depth 1 https://github.com/anza-xyz/kit "$M"; echo "RESULT upstream main $M"
./scripts/setup-test-validator.sh > /tmp/val.log 2>&1 || tail -20 /tmp/val.log
./scripts/start-shared-test-validator.sh > /tmp/valrun.log 2>&1 &
want compile pass pnpm turbo compile:js compile:typedefs
j() { (cd "packages/$1" && pnpm exec jest -c ../../node_modules/@solana/test-config/jest-unit.config.node.js --rootDir . "$2"); }
# red: the branch's tests against main's sources
SRC=$(git diff --name-only "$M" HEAD -- 'packages/*/src/*' | grep -v __tests__)
echo "sources reverted for red: $SRC"
git checkout -q "$M" -- $SRC; pnpm turbo compile:js --filter=@solana/rpc-transformers > /tmp/c1.log 2>&1
i=0; for t in $(git diff --name-only "$M" HEAD -- 'packages/*/src/__tests__/*'); do i=$((i+1)); p=$(echo $t | cut -d/ -f2); want "red-$i" fail j $p $(basename $t); grep -E '✕|●|Tests:' /tmp/red-$i.log | head -6; done
git checkout -q HEAD -- $SRC
[ -n "$SRC" ] && [ $i -gt 0 ] || { echo "RESULT BAD no red test ran"; BAD=1; }
want whole-build pass pnpm build
grep -E 'Tasks:|Failed:|Tests:' /tmp/whole-build.log | tail -15
finish
