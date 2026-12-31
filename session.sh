set +e; mkdir -p ../out
run(){ echo "\$ $*"; "$@"; echo "[exit $?]"; echo; }
run gh --version
run gh extension list
run gh actions-lock --version
run gh actions-lock --help
run gh actions-lock --verify
run gh actions-lock
run cat .github/workflows/actions.lock
run git diff -- .github/workflows/check.yml
run gh actions-lock --verify
run gh actions-lock --verify --json
cp .github/workflows/* ../out/
