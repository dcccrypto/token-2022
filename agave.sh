. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
echo "RESULT upstream master $(git ls-remote https://github.com/anza-xyz/agave refs/heads/master | cut -f1)"
sudo apt-get update -qq >/dev/null; sudo apt-get install -y -qq libudev-dev protobuf-compiler libclang-dev >/dev/null 2>&1
F=transaction-status/src/parse_token/extension/confidential_transfer.rs
source ci/rust-version.sh nightly > /tmp/rv.log 2>&1 || tail -5 /tmp/rv.log
rustup toolchain install "$rust_nightly" --profile minimal -c rustfmt > /tmp/tc.log 2>&1 || tail -20 /tmp/tc.log
rustup component add clippy >/dev/null 2>&1
t() { cargo test -p solana-transaction-status --lib "$@"; }
git show HEAD~1:$F > /tmp/base.rs; python3 ../ci/unfix.py $F HEAD~1; want reg-before fail t test_configure_account_with_registry; grep -E 'left|right|panicked' /tmp/reg-before.log | head -5
git checkout -q $F; want reg-after pass t; grep -E '^test result' /tmp/reg-after.log | head -3
want clippy pass cargo clippy -p solana-transaction-status --all-targets -- -D warnings
want format pass cargo "+$rust_nightly" fmt -p solana-transaction-status -- --check
finish
