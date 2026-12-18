# ~/.zshrc - sourced on every interactive zsh.
# Order matters: history -> completion -> plugins -> aliases -> integrations -> prompt.

# -----------------------------------------------------------------------------
# History
# -----------------------------------------------------------------------------
HISTFILE=$HOME/.zsh_history
HISTSIZE=100000
SAVEHIST=100000

setopt INC_APPEND_HISTORY    # write commands to file as they run
setopt EXTENDED_HISTORY      # timestamp + duration metadata
setopt HIST_IGNORE_DUPS      # don't record back-to-back duplicates
setopt HIST_IGNORE_SPACE     # ignore lines starting with a space
setopt HIST_REDUCE_BLANKS    # trim redundant whitespace
setopt HIST_FIND_NO_DUPS     # skip duplicates when searching
setopt HIST_SAVE_NO_DUPS     # skip duplicates when writing to file
setopt HIST_VERIFY           # don't auto-execute !! expansions, show first
setopt HIST_NO_STORE         # don't record `history`/`fc -l` themselves
# Deliberately NOT set: SHARE_HISTORY, HIST_IGNORE_ALL_DUPS.

# -----------------------------------------------------------------------------
# Completion
# -----------------------------------------------------------------------------
# Add zsh-completions from Homebrew before compinit runs.
if [[ -d "$HOMEBREW_PREFIX/share/zsh-completions" ]]; then
  fpath=("$HOMEBREW_PREFIX/share/zsh-completions" $fpath)
fi

autoload -Uz compinit && compinit

# Case-insensitive matching, then partial-word, then substring.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# -----------------------------------------------------------------------------
# Keybindings
# -----------------------------------------------------------------------------
# Use emacs-style line editing (Ctrl+A/E, Ctrl+R, etc). Without this, zsh
# infers vi mode from EDITOR=vim, which rebinds Ctrl+R to redisplay.
bindkey -e

# -----------------------------------------------------------------------------
# Plugins (Homebrew installs)
# zsh-syntax-highlighting MUST be sourced last among plugins.
# -----------------------------------------------------------------------------
if [[ -r "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

if [[ -r "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
alias ls="ls -G"
alias lop='sudo lsof -i -P | grep -i "listen"'
alias cputop="top -o cpu -O +rsize -s 5"
alias ppath="printenv PATH | tr ':' '\n'"
alias trash="trash -v"

alias be="bundle exec"
alias use-bundler="bundle exec zsh -l"

alias gst="git status"
alias gco="git checkout -p"
alias gap="git add -p"
alias gci="git commit -v"
alias gpl="git pull"
alias gpr="git pull --rebase"
alias gph="git push"

# Humor
alias arbys="ruby"
alias chittychitty="sudo"     # primary use-case: chittychitty !!
alias fucking="sudo"
alias please="sudo"
alias shotfun="shotgun"

# -----------------------------------------------------------------------------
# Functions
# -----------------------------------------------------------------------------
add-auto-login() {
  cat .ssh/id_rsa.pub | ssh "$1" 'cat >> .ssh/authorized_keys'
}

rcowsay() {
  local randcow
  randcow=$(cowsay -l | sed 1d | tr ' ' '\n' | gsort -R | head -1)
  cowsay -f "$randcow" "$@"
}

# -----------------------------------------------------------------------------
# Advent of Code
# -----------------------------------------------------------------------------
alias cdaoc="cd $HOME/projects/mikelikesbikes/advent-of-code-2022"

aocdl() {
  curl -b session=$(cat "${HOME}/.aocrc") "https://adventofcode.com/2022/day/$1/input" 2>/dev/null > input.txt
}

aocmk() {
  cp -r template "day-$1"
}

# -----------------------------------------------------------------------------
# Integrations
# -----------------------------------------------------------------------------
# fzf: `fzf --zsh` emits completion + keybindings (Ctrl+R history,
# Ctrl+T files, Alt+C cd). Requires fzf >= 0.48.
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# iTerm2 shell integration: install via iTerm2 > Install Shell Integration
[[ -r "$HOME/.iterm2_shell_integration.zsh" ]] && source "$HOME/.iterm2_shell_integration.zsh"

# -----------------------------------------------------------------------------
# Prompt (Starship)
# -----------------------------------------------------------------------------
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# -----------------------------------------------------------------------------
# Local overrides (not in the dotfiles repo)
# -----------------------------------------------------------------------------
[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# Added by dx-cli for Claude Code CA certificates
export NODE_EXTRA_CA_CERTS="/Users/mbusch/.claude/certs/salesforce-ca-bundle.pem"



# Created by `pipx` on 2026-05-14 20:19:10
export PATH="$PATH:/Users/mbusch/.local/bin"

# >>> aisuite >>>
export NODE_USE_SYSTEM_CA="1"
export UV_NATIVE_TLS="true"
export PATH="$PATH:/Users/mbusch/.aisuite/bin:/Users/mbusch/.aisuite/bin/aliases"
# <<< aisuite <<<
