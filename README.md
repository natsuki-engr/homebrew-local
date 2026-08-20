# homebrew-local

Personal Homebrew tap for fork builds.

## herdr

Fork of [herdrdev/herdr](https://github.com/herdrdev/herdr) built from the
`local` branch of [natsuki-engr/herdr](https://github.com/natsuki-engr/herdr).

```bash
brew tap natsuki-engr/local
brew install natsuki-engr/local/herdr
```

Supported: macOS arm64, Linux x86_64, Linux arm64.

Remove any existing herdr first — `conflicts_with` catches the homebrew-core
package but not a binary installed by the official `install.sh` at
`~/.local/bin/herdr`.

Updating, cutting releases, tracking upstream, and the macOS zig requirement are
documented in the fork's runbook:
**[FORK.md](https://github.com/natsuki-engr/herdr/blob/local/FORK.md)**
