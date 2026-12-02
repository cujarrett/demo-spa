# demo-spa

The sample Spa that Launchpad guest sandboxes run. One static `index.html`, served by nginx.

## Rules

- **Never run `git add`, `git commit`, `git push`, or any git command that writes to the index, history or remotes.** Output the commands for the user to run.
- **Never add a `Co-Authored-By` trailer or a "Generated with Claude Code" line** to commit messages or PR descriptions.
- **Always give a suggested commit message** when a task needs a commit. Give `git add`, with every file named, and the commit as two separate steps.
- **Never include environment variable values, file contents or internal paths in HTTP responses.** Public guests call this app.

### Pre-commit safety check

Before telling the user to commit, run `/security-review`. Once it says the changes are safe, offer a suggested commit message.

## Philosophy: Grug-Brained Development

> "Complexity very, very bad." ([grugbrain.dev](https://grugbrain.dev/))

- **Say no.** No feature or abstraction until it earns its place.
- **Scrutinize every new piece of complexity.** Each new dependency, file, setting, hook or abstraction has to earn its place. Before adding one, ask whether you can skip it or reuse what's already here. If something feels too complex, say so.
- **Boring, obvious code wins.**
- **Comments say why, in two or three lines.**
