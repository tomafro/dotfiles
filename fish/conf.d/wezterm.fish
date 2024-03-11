fileicon test /Applications/Wezterm.app/ > /dev/null || fileicon set /Applications/Wezterm.app/ ~/Dotfiles/wezterm/wezterm-icon.png

dotfiles-link "$DOTFILES_PATH/wezterm/wezterm.lua"    "$HOME/.config/wezterm/wezterm.lua"
