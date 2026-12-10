# ~/.zprofile - sourced on login shells, after zshenv and before zshrc.
# Put login-time setup here (things that only need to run once per login).

# Homebrew: sets HOMEBREW_PREFIX, HOMEBREW_CELLAR, HOMEBREW_REPOSITORY,
# PATH, MANPATH, INFOPATH correctly for Apple Silicon and Intel.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# asdf version manager shims
if [[ -r "$HOMEBREW_PREFIX/opt/asdf/libexec/asdf.sh" ]]; then
  source "$HOMEBREW_PREFIX/opt/asdf/libexec/asdf.sh"
fi

# Host-specific login overrides. Not checked into the repo.
[[ -r "$HOME/.zprofile.local" ]] && source "$HOME/.zprofile.local"

# Created by `pipx` on 2026-05-14 20:19:10
export PATH="$PATH:/Users/mbusch/.local/bin"
