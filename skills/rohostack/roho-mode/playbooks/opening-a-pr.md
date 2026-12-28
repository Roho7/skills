### Opening a PR

Invoked at the end of every other playbook.

Work from a git worktree off trunk, and keep unrelated work out of it. Rebase into small, landable commits. Before opening the PR, run `/deslop` from `cursor-team-kit` once over the branch diff. When that diff adds or changes comments, run `/no-comments` on it and fix the findings you accept.

Title: `type(scope): subject`, naming a real symbol when one carries the change. Load the `pr` skill and write the PR description in its template.

Stack follow-ups by base branch. Open PRs ready, through the run's PR tool with `draft: false`. Without one, use `gh pr create` without `--draft`, or `origin pr create --status open` when Origin's CLI resolves the repository. The one exception is a fix whose bug you never reproduced, which `playbooks/bug-fix.md` opens as a draft. Opening a PR does not start a babysit.
