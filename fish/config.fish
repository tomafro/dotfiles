abbr --add ls 'ls -ahGl'
abbr --add cal 'gcal --starting-day=1 .'
abbr --add db 'usql $DB_URL'

if test -e $HOME/.private/config.fish
  source $HOME/.private/config.fish
end

test -e {$HOME}/.iterm2_shell_integration.fish ; and source {$HOME}/.iterm2_shell_integration.fish

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
export PATH="$HOME/.local/bin:$PATH"
