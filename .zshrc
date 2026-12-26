if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
  eval "$(oh-my-posh init zsh)"
fi

#Prompt
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/tokyonight_storm.omp.json)"

#psql
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

# vim motions on commands
set -o vi

# eza with icons
alias ls="eza --icons=auto"
alias la="eza -la --icons=auto"
alias ll="eza -lh --icons=auto"


# flutter chrome exc
export CHROME_EXECUTABLE="/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"
export FLUTTER_WEB_TEMP_DIR="/tmp/flutter_web"

# Android SDK (Homebrew installation)
export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"
export ANDROID_HOME="$ANDROID_SDK_ROOT"
export PATH=$PATH:$ANDROID_SDK_ROOT/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_SDK_ROOT/platform-tools
export PATH=$PATH:$ANDROID_SDK_ROOT/emulator


# homebrew bin
export PATH=/opt/homebrew/bin:$PATH

# opencode
export PATH=$HOME/.opencode/bin:$PATH

eval "$(zoxide init zsh)"

# space every commmand entered
precmd() {
  echo ""
}

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# alias for claude code acessing my obsidian vault
# alias cn='claude --add-dir ~/vault --permission-mode acceptEdits'
export PATH="$HOME/.local/bin:$PATH"


# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
if [[ -s ~/.grok/completions/zsh/_gork ]] && (( ${+functions[compdef]} )); then autoload -Uz _gork && compdef _gork gork; fi
# <<< grok installer <<<
