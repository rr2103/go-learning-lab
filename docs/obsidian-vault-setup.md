# Set Up the Go Learning Obsidian Vault

This guide sets up a separate local Obsidian vault and makes it accessible to the repository-specific Claude Code skills.

## What lives where

- **GitHub repository:** curriculum, exercise instructions, code, tests, and the skill definitions.
- **Local Obsidian vault:** personal explanations, progress, review answers, mistakes, and learning history.
- **Claude Code skills:** `go-learning-coach` manages learning and review workflows; `obsidian-vault-maintainer` manages vault structure, templates, links, dashboard, and consistency.

The vault itself is not stored in GitHub. Do not commit personal notes or the absolute vault path.

## 1. Merge the repository changes

Merge the pull request containing:
- `docs/obsidian-learning-system.md`
- `docs/obsidian-vault-setup.md`
- `.claude/skills/go-learning-coach/SKILL.md`
- `.claude/skills/obsidian-vault-maintainer/SKILL.md`

Then update your local clone:

```bash
git switch main
git pull
```

If you have not cloned the repository yet, clone it and open the repository directory in your terminal.

## 2. Create the separate vault in Obsidian

1. Open Obsidian.
2. Choose **Create new vault**.
3. Name it **Go Learning**.
4. Choose a local folder. For example, you could use `~/Documents/Obsidian/Go Learning`. This is only an example; choose and remember the location you prefer.
5. Create the vault.

Do not create the vault inside the Git repository. Keeping it separate prevents personal notes from being committed accidentally.

## 3. Configure the vault path for Claude Code

The skills read the vault location from the `GO_LEARNING_VAULT` environment variable. This avoids hardcoding your personal path in Git.

On macOS using zsh, open your shell configuration:

```bash
nano ~/.zshrc
```

Add this line, replacing the example with the exact folder you selected in Obsidian:

```bash
export GO_LEARNING_VAULT="$HOME/Documents/Obsidian/Go Learning"
```

Save the file, then reload it:

```bash
source ~/.zshrc
```

Verify the variable and directory:

```bash
printf 'Vault path: %s\\n' "$GO_LEARNING_VAULT"
test -d "$GO_LEARNING_VAULT" && echo "Vault directory exists" || echo "Check the path"
```

The variable must point to the vault root — the folder containing the vault's `.obsidian` directory once Obsidian has created it.

## 4. Start Claude Code with the variable available

Open a new terminal window after setting the variable. Change to the Go Learning Lab repository and start Claude Code from that terminal:

```bash
cd /path/to/go-learning-lab
printf '%s\\n' "$GO_LEARNING_VAULT"
claude
```

Replace `/path/to/go-learning-lab` with your actual repository path. Starting Claude Code from this terminal ensures it inherits the environment variable.

If Claude Code was already running before you added the variable, close that session and start a new one.

## 5. Initialise the vault

In Claude Code, invoke the repository-specific skill:

```text
/obsidian-vault-maintainer
```

Ask it:

> Initialise my Go Learning vault using the repository's agreed tracking plan. Inspect the target first, create the folders, planning notes, dashboard, and templates, and verify the links. Do not create any fake progress.

The skill should:
- Verify the configured path.
- Create the agreed folders and initial Markdown files.
- Link the vault to the repository roadmap.
- Create empty review logs and templates.
- Create a dashboard showing no recorded progress yet.
- Verify the files and links.

Open or reopen the vault in Obsidian if needed. Obsidian will index the Markdown files automatically.

## 6. Use the two skills

### Learning and review

Use:

```text
/go-learning-coach
```

Examples:
- "Start my next Go lesson."
- "I completed Exercise 01; review my implementation and record it."
- "Start today's combined review."
- "Show my learning progress."

This skill enforces next-day reviews and schedules Day 7 and Day 30 retention checks.

### Vault maintenance

Use:

```text
/obsidian-vault-maintainer
```

Examples:
- "Audit my vault for broken links and inconsistent properties."
- "Show me the current folder structure."
- "Update the dashboard without changing my learning history."
- "Check for duplicate exercise notes."

The maintenance skill does not decide whether you have mastered Go concepts.

## 7. Verify the privacy boundary

From the repository root, check that the vault is not inside the repository:

```bash
git rev-parse --show-toplevel
printf '%s\\n' "$GO_LEARNING_VAULT"
```

The two paths should be separate. Do not add the vault folder to Git, create a symlink to it inside the repository, or commit the local environment configuration.

## Troubleshooting

- **Skill says the variable is missing:** check `echo "$GO_LEARNING_VAULT"`, reload `~/.zshrc`, and start a fresh Claude Code terminal session.
- **Directory does not exist:** check the exact folder selected in Obsidian; do not let the skill guess another path.
- **Claude Code cannot write:** confirm the terminal process has permission to access the vault folder and that macOS has not denied access.
- **Obsidian does not show new notes:** switch away and back to the vault or reopen it. The files are ordinary Markdown and do not require a plugin.
- **A skill reports an unverified write:** inspect the named file in Obsidian or the filesystem before retrying.

## Completion checklist

- [ ] Separate `Go Learning` vault created in Obsidian.
- [ ] `GO_LEARNING_VAULT` points to the exact vault root.
- [ ] Claude Code started from a terminal that inherits the variable.
- [ ] `obsidian-vault-maintainer` initialised and verified the structure.
- [ ] Dashboard and templates are visible in Obsidian.
- [ ] `go-learning-coach` can read and update learning records.
- [ ] No personal notes or absolute vault path are committed to GitHub.
