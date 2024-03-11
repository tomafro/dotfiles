dotfiles-link "$DOTFILES_PATH/git/gitconfig" "$HOME/.gitconfig"
dotfiles-link "$DOTFILES_PATH/git/gitignore" "$HOME/.gitignore"

set --export GIT_EDITOR "zed --wait"
set --export GIT_AUTHOR_NAME "Tom Ward"
set --export GIT_AUTHOR_EMAIL "tom@popdog.net"

abbr --add s 'git status -sb'
abbr --add d 'git diff --word-diff --color-words'
abbr --add c 'git diff --cached --word-diff --color-words'
abbr --add recent 'git branch --no-merged (git-main-branch) --sort=-committerdate --format="%(committerdate:relative)%09%(refname:short)"'
