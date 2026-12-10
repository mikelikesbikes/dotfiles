# ~/.zshenv - sourced on every zsh invocation (login, interactive, scripts).
# Keep this file minimal: env vars + PATH only. No output, no interactive bits.

# Editor
export EDITOR="vim"
export BUNDLER_EDITOR="cursor"

# Paths to things other shells/tools look for
export DOTFILES="$HOME/.dotfiles"
export MYVIMRC="$HOME/.vimrc"
export STARSHIP_CONFIG="$DOTFILES/starship.toml"

# ls colors (BSD/macOS ls)
export LSCOLORS=gxfxcxdxbxegedabagacad

# cd autocomplete roots
# Bind the cdpath array and the CDPATH env var to the same value.
typeset -T CDPATH cdpath :
cdpath=(. "$HOME" "$HOME/projects")

# Native library search path (used by some gems/native builds)
export LIBRARY_PATH="/opt/homebrew/lib"

# asdf's go leaves GOPATH unset, so `go install` binaries default to a
# version-specific dir (.../golang/<ver>/bin) that isn't on PATH. Pin GOBIN
# to the stable $HOME/go/bin (added to PATH below) so installed binaries
# always land somewhere reachable, regardless of the active Go version.
export GOBIN="$HOME/go/bin"

# PATH - zsh keeps $path and $PATH linked; `typeset -U` dedupes.
# GOPATH defaults to $HOME/go when unset; we just want $GOPATH/bin on PATH.
typeset -U path PATH
path=(
  "./bin"
  "$HOME/bin"
  "${GOPATH:-$HOME/go}/bin"
  "/Applications/MacVim.app/Contents/bin"
  $path
)
