. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
F=public/templates/accountsPage.njk
agave 2.1.9
want install pass pnpm install --frozen-lockfile
want build pass pnpm build
want lint pass pnpm lint
git show HEAD~1:$F > $F; want codama-before fail pnpm test:unit; grep -E 'FAIL|Tests |AssertionError' /tmp/codama-before.log | head -6
git checkout -q $F; want codama-after pass pnpm test:unit; grep -E 'Tests ' /tmp/codama-after.log
want suite pass bash -c 'pnpm build && pnpm test'
want clean pass bash -c 'test -z "$(git status --porcelain)" || { git status --porcelain; exit 1; }'
finish
