# Unsloth Model Keeper

Pick a set of models to keep resident in local Unsloth Studio. The interactive
terminal app checks that the entire selection is loaded before saving it.

## Rootless install from this local Homebrew tap

Requires Linux with a systemd user manager, `/usr/bin/python3`, and Unsloth Studio
at `http://127.0.0.1:8888`. The tap can be this local Git repository; publishing is
optional. Homebrew installs the committed `main` branch.

Clone or copy the Git repository wherever you like, then run these commands
from the root of that checkout:

```sh
brew tap local/unsloth-model-keeper "$(pwd -P)"
brew install --HEAD local/unsloth-model-keeper/unsloth-model-keeper
unsloth-model-keeper configure
```

At the prompt, use a separate **full-access** Studio API key from
**Settings → API**. Keep remote client keys inference-only.

The app enables `unsloth-model-keeper.timer` in your user manager. It checks at
manager startup and every ten minutes, using Studio's saved launch settings.
The picker lists cached GGUF repository variants by their full `repo:QUANT`
IDs so the timer can reload the exact quant you picked. Reselect any old bare
GGUF repo IDs before using the timer.

The app requests alongside loading and offers to enable Studio's **When they
fit** mode when needed. All selected models must appear loaded in Studio's
final catalog. If a new selection fails that check, the previous saved
selection stays in place.

For checks before login, the user manager must have lingering enabled
(`loginctl show-user "$USER" -p Linger`). The loader assumes the existing
`unsloth-studio.service` provides Studio; it does not configure Studio's network
exposure, model settings, or remote keys. If Studio's idle unload is enabled,
the check can reload a model at the next interval rather than keeping it
continuously resident.

The key and model IDs are stored in the owner-only file
`~/.config/unsloth-model-keeper/profile.json`. The key is saved as soon as Studio
accepts it, even if you cancel model selection. The timer reads the profile via
systemd's `LoadCredential`. No key goes into a unit file, shell command, or log.

```sh
systemctl --user list-timers unsloth-model-keeper.timer
unsloth-model-keeper logs           # last 50 service log lines
unsloth-model-keeper logs -b -n 20  # last 20 from this boot
unsloth-model-keeper logs -f        # follow model checks live
```

## Uninstall

```sh
unsloth-model-keeper unregister --purge
brew uninstall unsloth-model-keeper
brew untap local/unsloth-model-keeper
```

`--purge` removes the saved selection and local copy of its key. Revoke the
separate key in Studio if you're retiring it.
