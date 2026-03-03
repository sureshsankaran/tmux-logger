# tmux-logger

Live-stream tmux session output to a log file. Enables read-only viewing of any tmux session — useful for pair programming, monitoring, or auditing.

Works regardless of who is driving the session. Logging is attached at the tmux server level, not to your client.

## Install

```bash
git clone https://github.com/sureshsankaran/tmux-logger.git
cd tmux-logger
./install.sh
```

This copies `tmux-logger` and `tmux-logger-filter` to `~/.local/bin/`. Make sure that directory is in your `PATH`:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Usage

```bash
# Start logging a session
tmux-logger start my-session

# Stop logging
tmux-logger stop my-session

# Tail the log file (read-only live view)
tmux-logger view my-session

# Show which sessions are being logged
tmux-logger status

# List all log files
tmux-logger list
```

If you're already inside a tmux session, the session name is auto-detected — no need to specify it:

```bash
tmux-logger start
tmux-logger stop
```

### Raw mode

By default, ANSI escape codes are stripped for clean plain-text output. Use `--raw` to preserve them (useful if the viewer wants color via `less -R`):

```bash
tmux-logger start my-session --raw
```

## How it works

- Uses tmux's built-in `pipe-pane` to capture pane output
- A small Perl filter (`tmux-logger-filter`) strips ANSI escape sequences in real time
- tmux hooks (`after-split-window`, `after-new-window`) ensure newly created panes are automatically logged
- Log files are stored in `~/.tmux-logs/<session-name>.log`
- State tracking via `~/.tmux-logs/.state/` so `status` knows what's active

## Remote viewing

The log file can be tailed from any machine that has access:

```bash
# Via SSH
ssh myserver 'tail -f ~/.tmux-logs/my-session.log'

# Via Tailscale
ssh macmini 'tail -f ~/.tmux-logs/dev.log'
```

## Requirements

- tmux
- Perl (ships with macOS and most Linux distros)
- Bash 4+

## License

MIT
