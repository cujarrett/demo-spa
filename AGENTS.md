# demo-spa

The sample Spa that Launchpad guest sandboxes run. One static `index.html`, served by nginx.

## Rules

- **Never run `git add`, `git commit`, `git push`, or any git command that writes to the index, history or remotes.** Output the commands for the user to run.
- **Never add a `Co-Authored-By` trailer or a "Generated with Claude Code" line** to commit messages or PR descriptions.
- **Always give a suggested commit message** when a task needs a commit. Give `git add`, with every file named, and the commit as two separate steps.
- **Never include environment variable values, file contents or internal paths in HTTP responses.** Public guests call this app.

### Screen sizes

- **14 inch MacBook Pro: pages fit without scrolling wherever possible.** That is 1512 x 861 inside the browser, footer included.
- **iPhone 14 Pro: every page is painless.** That is 393 x 660 inside Safari, with no sideways scrolling and the main action on the first screen.
- **Apple Studio Display: the page scales up to fill it.** That is 2560 x 1300 inside the browser. Sizes are in rem and the root font size grows with the window.
- Check all three sizes before calling a layout change done.

### Pre-commit safety check

Before telling the user to commit, run `/security-review`. Once it says the changes are safe, offer a suggested commit message.

## Philosophy: Grug-Brained Development

> "Complexity very, very bad." ([grugbrain.dev](https://grugbrain.dev/))

- **Say no.** No feature or abstraction until it earns its place.
- **Scrutinize every new piece of complexity.** Each new dependency, file, setting, hook or abstraction has to earn its place. Before adding one, ask whether you can skip it or reuse what's already here. If something feels too complex, say so.
- **Boring, obvious code wins.**
- **Comments say why, in two or three lines.**
