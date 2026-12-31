set +e; mkdir -p ../out
run(){ echo "\$ $*"; "$@"; echo "[exit $?]"; echo; }
run gh --version
run sha256sum .github/workflows/actions.lock
run gh actions-lock --verify
run gh actions-lock --verify --json
run gh actions-lock
run git status --short
run gh actions-lock --relock
run git diff -- .github/workflows/
run gh actions-lock --verify
run sha256sum .github/workflows/actions.lock
run cat .github/workflows/actions.lock
