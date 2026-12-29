. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
echo "RESULT upstream main $(git ls-remote https://github.com/solana-program/associated-token-account refs/heads/main | cut -f1)"
agave 4.3.2
export RUST_TOOLCHAIN_NIGHTLY=$(sed -n '/metadata.toolchains/,/^$/s/^nightly = "\(.*\)"/\1/p' Cargo.toml); echo "RESULT nightly $RUST_TOOLCHAIN_NIGHTLY"; rustup toolchain install $RUST_TOOLCHAIN_NIGHTLY --profile minimal -c rustfmt,clippy > /tmp/tc.log 2>&1 || tail -20 /tmp/tc.log
build() { make build-sbf-pinocchio-program && make build-sbf-program; }
F=pinocchio/program/src/recover.rs
git show HEAD~1:$F > $F; want ata-build-main pass build
want ata-before fail make test-pinocchio-program; grep -E 'AccountBorrowFailed|FAILED|^test result: F' /tmp/ata-before.log | sort | uniq -c | head -6
git checkout -q $F; want ata-build-fix pass build
want ata-after pass make test-pinocchio-program
want ata-legacy pass make test-program
want clippy pass make clippy-pinocchio-program
want format pass make format-check-pinocchio-program
finish
