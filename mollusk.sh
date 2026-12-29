. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
sudo apt-get update -qq >/dev/null; sudo apt-get install -y -qq protobuf-compiler >/dev/null 2>&1
agave 4.3.2
N=$(make nightly-version); rustup toolchain install "$N" --profile minimal -c rustfmt,clippy > /tmp/tc.log 2>&1 || tail -20 /tmp/tc.log
for t in format format-test-programs; do want $t pass make $t; done
want build-programs pass make build-test-programs
t() { cargo test -p mollusk-svm --test rent_checks; }
git checkout -q HEAD~1 -- harness/src
want mollusk-before fail t; grep -E '^test ' /tmp/mollusk-before.log
git checkout -q HEAD -- harness/src
want mollusk-after pass t; grep -E '^test ' /tmp/mollusk-after.log
want suite pass make test
grep -hE "^test result" /tmp/suite.log | sort | uniq -c
for t in clippy clippy-test-programs; do want $t pass make $t; done
finish
