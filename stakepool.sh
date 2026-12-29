. "$GITHUB_WORKSPACE/ci/lib.sh"; head_info
F=clients/py/stake_pool/instructions.py
agave "$(sed -n '/metadata.cli/,/^$/s/^solana = "\(.*\)"/\1/p' Cargo.toml)"
want venv pass make setup-py-venv-clients-py
t() { (cd clients/py && ./venv/bin/python3 -m pytest tests/test_instructions.py); }
git show HEAD~1:$F > $F; want sp-before fail t; grep -E '^(E |FAILED)' /tmp/sp-before.log | head -4
git checkout -q $F; want sp-after pass t
want sp-mypy pass make lint-py-clients-py
want sp-flake8 pass make format-check-py-clients-py
want sbf pass cargo build-sbf --arch v3 --manifest-path program/Cargo.toml
want suite pass make test-py-clients-py
grep -E '(passed|failed) in ' /tmp/suite.log | tail -1
finish
