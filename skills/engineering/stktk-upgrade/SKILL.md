---
name: stktk-upgrade
description: Publish a new stktk version at patch on every package, or minor when named, then run the upgrade.
disable-model-invocation: true
---

# stktk Upgrade

The **upgrade** is not done when `npm run publish` exits 0. It is done when `. ./bin/upgrade.sh` succeeds after that publish.

Typing `/stktk-upgrade` is the go-ahead for a **patch** bump on every package. Typing `/stktk-upgrade minor` is the go-ahead for a **minor** bump on every package. Do not ask again.

The bump is `patch` unless this invocation names `minor`. Any other bump word: stop and name those two.

Keep Node 14.18.2 and whatever `mac.sh` exported in the **same shell** for every later step. `. ./bin/mac.sh` and `. ./bin/upgrade.sh` mean source — not a subshell.

## Steps

1. **Preconditions.** Working directory is the stktk repo root: `bin/mac.sh`, `bin/upgrade.sh`, and a `package.json` that defines `publish`. Done when all three hold. Stop and name whichever is missing.

2. **Pull.** `git pull`. This is the first action; Node, mac.sh, commit, publish, and upgrade run only after it. Needs network. Done when it exits 0 and the branch includes its upstream. Non-zero: show the output and stop.

3. **Node.** If `nvm` is not a shell function, source it (`export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"; . "$NVM_DIR/nvm.sh"`). Run `nvm use 14.18.2`. Done when `node -v` is `v14.18.2`. Missing nvm or that version: stop and name it. Do not install Node.

4. **mac.sh.** Run `. ./bin/mac.sh`. Done when it exits 0. Non-zero: show the output and stop.

5. **Commit.** `git status`. Clean: skip. Dirty: stage and commit the uncommitted work; message from the diff, matching the repo's style. Done when `git status` is clean. Do not push. A file that looks like a secret: stop and name it.

6. **Publish.** Run `npm run publish -- <bump> --force-publish --yes`, with `<bump>` from this invocation. Arguments after `--` reach `lerna publish` in that script: `<bump>` is the version keyword, `--force-publish` includes every package, `--yes` skips lerna's confirm. Needs network. Done when the command exits 0. Non-zero: show the output and stop. Do not run upgrade after a failed publish.

7. **Upgrade.** Run `set --`, then `. ./bin/upgrade.sh`. Needs network. Done when it exits 0. If publish already succeeded and upgrade exits non-zero: show the output. Done with diagnosis when that output names the failing command or error. Then run `set --` and `. ./bin/upgrade.sh` again, leaving the published packages in place. Done when a retry exits 0. Retry still non-zero: show the output and stop.

8. **Report** exactly one of:

   - **Upgraded** — node version, bump (`patch` or `minor`), whether a commit landed (and its SHA), publish succeeded, upgrade succeeded.
   - **Stopped** — which step failed, and the output.

9. Run `npm config set registry https://registry.npmjs.org/`
