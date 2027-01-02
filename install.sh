#!/usr/bin/env bash
# Sets up a new Ubuntu machine from this repo. Safe to run more than once.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OMP_VERSION=v33.6.1
OMP_SHA256=a6676a888f5708b22b80b85eababe671ab069072a91fae6e237fdfc1479675f8

if [ "$(uname -s)" != Linux ] || ! command -v apt-get >/dev/null; then
  echo "This script is for Ubuntu/Debian only." >&2
  exit 1
fi

say() { printf '\n==> %s\n' "$*"; }

# Print a package list without comments and blank lines.
list() { grep -vE '^[[:space:]]*(#|$)' "$1"; }

# Link $2 -> $1, but never replace a real file or folder.
link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skipped $2 (already exists and is not a link)"
    return
  fi
  mkdir -p "$(dirname "$2")"
  ln -sfn "$1" "$2"
  echo "linked $2"
}

say "apt packages"
sudo apt-get update
list "$repo/packages/apt.txt" | xargs sudo apt-get install -y

say "snap packages"
while read -r name flags; do
  if snap list "$name" >/dev/null 2>&1; then
    echo "$name already installed"
  else
    # $flags is unquoted on purpose: it may be empty or hold several flags
    sudo snap install "$name" $flags </dev/null
  fi
done < <(list "$repo/packages/snap.txt")

say "Oh My Posh"
if command -v oh-my-posh >/dev/null || [ -x "$HOME/.local/bin/oh-my-posh" ]; then
  echo "already installed"
elif [ "$(uname -m)" != x86_64 ]; then
  echo "skipped: the pinned download is for x86_64 only"
else
  tmp="$(mktemp)"
  curl -fsSL -o "$tmp" "https://github.com/JanDeDobbeleer/oh-my-posh/releases/download/$OMP_VERSION/posh-linux-amd64"
  echo "$OMP_SHA256  $tmp" | sha256sum -c -
  mkdir -p "$HOME/.local/bin"
  install -m 755 "$tmp" "$HOME/.local/bin/oh-my-posh"
  rm -f "$tmp"
fi

say "LazyVim"
if [ -e "$HOME/.config/nvim" ]; then
  echo "~/.config/nvim already exists, left alone"
else
  git clone --depth 1 https://github.com/LazyVim/starter "$HOME/.config/nvim"
  rm -rf "$HOME/.config/nvim/.git"
  # the starter's keymaps file is only comments; ours is linked below
  rm -f "$HOME/.config/nvim/lua/config/keymaps.lua"
fi

# Add our plugins and keymaps on top. Neovim downloads the plugins on first launch.
lazyvim_json="$HOME/.config/nvim/lazyvim.json"
if [ -f "$HOME/.config/nvim/lua/config/lazy.lua" ]; then
  # LazyVim only creates this file on first launch. Without a version, it
  # treats the file as an old format and breaks the extras names.
  [ -s "$lazyvim_json" ] || echo '{"extras": [], "install_version": 8, "version": 8}' > "$lazyvim_json"
  for f in "$repo"/.config/nvim/plugins/*.lua; do
    link "$f" "$HOME/.config/nvim/lua/plugins/$(basename "$f")"
  done
  link "$repo/.config/nvim/config/keymaps.lua" "$HOME/.config/nvim/lua/config/keymaps.lua"
  # Use solarized-osaka, which colorscheme.lua sets to transparent. LazyVim's default is tokyonight.
  lazy_lua="$HOME/.config/nvim/lua/config/lazy.lua"
  if ! grep -q 'colorscheme = "' "$lazy_lua"; then
    sed -i 's|{ "LazyVim/LazyVim", import = "lazyvim.plugins" }|{ "LazyVim/LazyVim", import = "lazyvim.plugins", opts = { colorscheme = "solarized-osaka" } }|' "$lazy_lua"
    grep -q 'colorscheme = "solarized-osaka"' "$lazy_lua" || echo "could not set the theme in $lazy_lua, set it by hand"
  fi
  # keymaps.lua and flutterTools.lua need Telescope, which LazyVim leaves off by default
  updated="$(jq '.extras = ((.extras // []) + ["lazyvim.plugins.extras.editor.telescope"] | unique)' "$lazyvim_json")"
  printf '%s\n' "$updated" > "$lazyvim_json"
fi

say "keyd"
if [ -e /etc/keyd/default.conf ]; then
  echo "/etc/keyd/default.conf already exists, left alone"
else
  sudo install -Dm 644 "$repo/.config/keyd/default.conf" /etc/keyd/default.conf
  sudo systemctl enable keyd
  sudo systemctl restart keyd
fi

say "Tailscale"
# The whole machine on the tailnet (file sending, remote desktop). Rex has its own built-in copy.
if command -v tailscale >/dev/null; then
  echo "already installed"
else
  curl -fsSL https://tailscale.com/install.sh | sh
fi

say "Brave"
if command -v brave-browser >/dev/null; then
  echo "already installed"
else
  curl -fsSL https://dl.brave.com/install.sh | sh
fi

say "Rex server"
if command -v rex >/dev/null; then
  echo "already installed"
else
  curl -fsSL https://pkgs.superlogical.com/rex/install.sh | sh
fi

# Serve Rex over Tailscale so the Mac and iPhone apps can connect.
# To use another device name: REX_NAME=my-name ./install.sh
rex_conf="$HOME/.config/systemd/user/rex.service.d/tailscale.conf"
if [ -e "$rex_conf" ]; then
  echo "$rex_conf already exists, left alone"
else
  mkdir -p "$(dirname "$rex_conf")"
  cat > "$rex_conf" <<CONF
[Service]
ExecStart=
ExecStart=/usr/bin/rex server run --log-format text --tailscale --tailscale-hostname ${REX_NAME:-$(hostname)}
CONF
  systemctl --user daemon-reload
  loginctl enable-linger # keep running while logged out
  systemctl --user enable --now rex.socket rex.service
fi

say "links"
link "$repo/.config/ohmyposh" "$HOME/.config/ohmyposh"
link "$repo/.config/skills" "$HOME/.agents/skills"
link "$repo/.config/ghostty/keybinds" "$HOME/.config/ghostty/keybinds"
link "$repo/bin/hw" "$HOME/.local/bin/hw"
# open Brave after login
link "$repo/.config/autostart/brave-browser.desktop" "$HOME/.config/autostart/brave-browser.desktop"
ghostty_config="$HOME/.config/ghostty/config.ghostty"
if ! grep -qs '^config-file = keybinds' "$ghostty_config"; then
  printf '\n# tmux-style shortcuts, linked from dotfiles\nconfig-file = keybinds\n' >> "$ghostty_config"
fi
if ! grep -qsE '^background(-opacity)? *=' "$ghostty_config"; then
  printf '\n# see-through window, same look as the Mac\nbackground = #03161C\nbackground-opacity = 0.85\n' >> "$ghostty_config"
fi

say "shell setup"
add_block() { # $1 = shell name, $2 = rc file
  if grep -qs 'dotfiles: oh-my-posh' "$2"; then
    echo "$2 already set up"
    return
  fi
  cat >> "$2" <<BLOCK

# >>> dotfiles: oh-my-posh + eza >>>
export PATH="\$HOME/.local/bin:\$PATH"
if command -v oh-my-posh >/dev/null; then
  eval "\$(oh-my-posh init $1 --config "\$HOME/.config/ohmyposh/tokyonight_storm.omp.json")"
fi
if command -v eza >/dev/null; then
  alias ls="eza --icons=auto"
  alias la="eza -la --icons=auto"
  alias ll="eza -lh --icons=auto"
fi
# <<< dotfiles: oh-my-posh + eza <<<
BLOCK
  echo "updated $2"
}
add_block bash "$HOME/.bashrc"
add_block zsh "$HOME/.zshrc"

say "Done. Open a new terminal, then run:"
echo "  gh auth login"
echo "  sudo tailscale up --operator=$USER   # sign in to Tailscale; send files without sudo"
echo "  rex server status   # open the link it shows to sign in to Tailscale"
