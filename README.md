# tckt Homebrew distribution

This repository contains the Homebrew Formula and binary release assets for tckt.

The releases provide prebuilt binaries for macOS 14 or later (Apple Silicon and Intel)
and Linux x86_64 or ARM64, depending on the formula. No Rust, Node.js, or pnpm is required.

```sh
brew install ut0s/tckt/tckt@stable
cd /path/to/project
tckt init
tckt web
```

`brew install ut0s/tckt/tckt` also installs the stable formula.
For development snapshots, use `brew install ut0s/tckt/tckt@dev`.
Use the same formula name with `brew upgrade`, `brew test`, and `brew services`.
Both formulas provide the `tckt` command and use the same local data. To switch,
stop the current Homebrew service if running, uninstall the current formula, and
install the other formula. Start its service if needed.

CLI: `tckt --help`; terminal UI: `tckt`; MCP: `tckt mcp --all-projects`.
Agent plugins: `tckt plugin install codex`, `tckt plugin install claude`, or `tckt plugin install antigravity`.
Install the corresponding host CLI first. The Codex plugin also requires Python 3.9 or later.
After upgrading tckt, rerun the plugin install command and open a new host session.
For an optional login server, use `brew services start ut0s/tckt/tckt@stable` or `brew services start ut0s/tckt/tckt@dev`.
On Linux, Homebrew service management requires systemd.
On macOS, stop a pre-existing `tckt service install` with `tckt service uninstall` first.
Projects, configuration, and task files are preserved on uninstall.

On macOS, the formulas install PipoPapo 0.1.2 for audio notifications.
On Linux, install PipoPapo separately and make `pppp` available on the server's PATH.
