set +e; w=$(mktemp -d); cd "$w"; mkdir library-fines; cd library-fines
git init -q -b main; git config user.name "Practice Learner"; git config user.email learner@example.invalid; git config commit.gpgsign false; git config core.autocrlf false
printf 'fine_per_day=2\n' > rate.txt; git add -- rate.txt; git commit -q -m "Add the daily fine"
mkdir config; printf 'DEMO_KEY=not-a-real-key\n' > config/local.env; printf 'fine_per_day=3\n' > rate.txt; git add -- rate.txt config/local.env
r(){ printf '$ %s\n' "$*"; eval "$*"; printf '[exit %s]\n\n' $?; }
r "git status --short"
r "git restore --staged -- config/local.env"
r "printf 'config/local.env\n' > .gitignore"
r "printf 'DEMO_KEY=\n' > config/local.env.example"
r "git add -- .gitignore config/local.env.example"
r "git status --short"
r "git diff --staged --name-only"
r "git check-ignore -v config/local.env"
r "git commit -q -m \"Raise the fine and protect local config\""
r "git ls-tree -r --name-only HEAD"
r "git log --oneline --all -- config/local.env"
r "git grep -F \"DEMO_KEY=not-a-real-key\" HEAD --"
r "cat config/local.env"
