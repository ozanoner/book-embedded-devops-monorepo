# AGENTS.md

Instructions for AI coding agents working in this repository.

## Commands

Run from the repository root, inside the Dev Container:

```bash
idf.py -C blinky build                            # build the application
robot --outputdir tmp/ tests/wokwi_serial.robot   # run the Wokwi acceptance test
robot --outputdir tmp/ -t "<test name>" tests/wokwi_serial.robot   # run one test
```

The test writes the simulator output to `tmp/wokwi_output.txt`, and the Wokwi
CLI reads `WOKWI_CLI_TOKEN` from `.env` inside the Dev Container. Use these
commands as written; do not invent flags.

## Project

ESP-IDF v6.0 firmware for the ESP32-DevKitC in `blinky/`, built with FreeAct
active objects. `ci.yml` builds it and runs the Wokwi acceptance test on every
push and pull request.

## Skills

`.agents/skills/` ships `esp-idf`, `esp-idf-components` and `archify`. Load a
skill before answering a question it covers instead of guessing.

## Development

Work on one issue per session. Stop at every approval gate.

1. Read the issue, then the code and the tests it touches. Restate the goal and
   the acceptance criteria as a short Given/When/Then list. Ask when anything
   is unclear. Wait for approval.
2. Create a branch off `main`: `<type>/<number>-<short-name>`, where `type` is
   `feat`, `fix` or `chore` (for example `feat/12-blink-rate`).
3. Write the acceptance test first: extend `tests/wokwi_serial.robot` or add a
   test file. Run it and show the failing output. Wait for approval.
4. Implement the change in small commits on the branch.
5. Run the build and the test. Report the commands and their result.
6. Open a pull request that closes the issue, using the format below.
7. Wait for the review.

### Stop and ask before

- editing `.github/`, `.devcontainer/` or `opencode.json`
- changing the target, `sdkconfig` defaults, `diagram.json` or `wokwi.toml`
- adding a component, a dependency or a tool
- deleting or renaming files
- any change outside the issue

### Pull request format

- What changed and why
- How it was tested: the commands and the result
- Open questions and follow-ups
- `Closes #<issue>`

## Release

The tag `ch11-vX.Y.Z` starts the release workflow. The agent prepares a release
when asked; the human completes it.

1. Propose the next version from the commits since the last tag: `feat` raises
   the minor version, `fix` the patch version, a breaking change the major.
   Wait for the human to confirm the number.
2. Create a branch off `main`: `release/vX.Y.Z`.
3. Write `X.Y.Z` into `blinky/version.txt` and regenerate the changelog with
   `git cliff --tag ch11-vX.Y.Z -o CHANGELOG.md`. Commit both as
   `chore(release): prepare for ch11-vX.Y.Z`.
4. Refresh the architecture diagram with the archify skill (never hand-edit it)
   and commit it as `docs(architecture): refresh diagram for ch11-vX.Y.Z`. CI
   comments the diagram diff but does not analyze C source.
   Copy the candidate JSON that the Archify build step writes
   (`build-*/candidate.json`) to `docs/architecture.json` and commit both files
   together; CI compares `docs/architecture.json` between the base and head
   commits. Do not copy the compact graph patch.
5. Open a pull request. The build and the Wokwi test must pass.
6. Stop after the merge. The human tags `main`:

   ```bash
   git tag -a ch11-vX.Y.Z -m "ch11-vX.Y.Z"
   git push origin ch11-vX.Y.Z
   ```

## Rules

- Commits follow Conventional Commits: `feat|fix|test|docs|chore(<scope>): <summary>`.
  One concern per commit; the body explains why.
- Never commit to `main`, force-push, rewrite shared history, merge a pull
  request, create or move a tag. `blinky/version.txt` and `CHANGELOG.md` change
  in the release steps only, on request.
- Secrets stay in `.env` (gitignored). Never print, commit or paste a token.
- Evidence over claims: report the command and its actual output. When a check
  cannot run or the result is unclear, stop and ask instead of guessing.
