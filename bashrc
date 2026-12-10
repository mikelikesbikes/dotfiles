# nothing here for now... need to move common settings (eg. login & non-login) here
test -r "/etc/bashrc" && source "/etc/bashrc"
#test -r "$HOME/.bash_profile" && source "$HOME/.bash_profile"

# >>> aisuite >>>
export NODE_USE_SYSTEM_CA="1"
export UV_NATIVE_TLS="true"
export PATH="$PATH:/Users/mbusch/.aisuite/bin:/Users/mbusch/.aisuite/bin/aliases"
# <<< aisuite <<<
