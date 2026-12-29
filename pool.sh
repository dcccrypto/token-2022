. "$GITHUB_WORKSPACE/ci/lib.sh"; echo "RESULT head $(git rev-parse HEAD)"
git fetch -q https://github.com/solana-program/single-pool main; M=$(git rev-parse FETCH_HEAD); echo "RESULT upstream main $M"
git -c user.name=ci -c user.email=ci@localhost merge -q --no-edit $M || exit 1
want install pass pnpm install --frozen-lockfile
want build pass pnpm -r build
want sbf pass make build-sbf-program
F=clients/js-legacy/src/internal.ts; t() { (cd clients/js-legacy && pnpm build && pnpm test); }
git show $M:$F > $F; want pool-before fail t; grep -E 'constructor|TypeError|✘|Tests ' /tmp/pool-before.log | head -8
git checkout -q $F; want pool-after pass t; grep -E 'Tests ' /tmp/pool-after.log | head
want lint pass bash -c 'cd clients/js-legacy && pnpm lint && pnpm format'
finish
