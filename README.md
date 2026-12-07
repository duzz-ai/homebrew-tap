# Duzz

`duzz` puts your devices in your terminal: this Mac's simulators and phones, your team's Duzz hosts and Duzz's cloud devices.

Every device runs as a recorded session (video, device log, network) that you, or your coding agent, can drive.

Give your coding agent the same devices: `claude mcp add duzz -- duzz mcp`

## Install

```
brew install duzz-ai/tap/duzz
```

Or, without Homebrew:

```
curl -fsSL https://duzz.ai/install.sh | sh
```

Homebrew installs on Apple silicon Macs, with its own Python: nothing else to set up.

## Quick start

| Command | What it does |
|---|---|
| `duzz` | This machine at a glance, and what to run next |
| `duzz login` | Sign in with an API key (Duzz → Settings → API keys) |
| `duzz devices` | The devices you can use, this Mac's first |
| `duzz start ios` | Start a session on an iOS device |
| `duzz tap 500 620` | Tap the screen (positions on a 0–1000 grid, whatever the resolution) |
| `duzz screenshot` | The screen now |

`duzz --help` lists every command: swipe, type, logs, network, sessions, and more.

## Make a machine a Duzz host

A Duzz host runs your team's devices for everyone in your workspace: this Mac's simulators, the phones plugged into it, browsers.

1. In Duzz, open Settings → Hosts → Add host.
2. Run the command it shows on the machine:

```
curl -fsSL https://duzz.ai/install.sh | sh -s -- --code <code>
```

Then `duzz host status` shows its devices.

## More

[duzz.ai](https://duzz.ai)
