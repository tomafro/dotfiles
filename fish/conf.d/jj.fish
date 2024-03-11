dotfiles-link "$DOTFILES_PATH/jj/config.toml" /Users/tom/.config/jj/config.toml #(jj config path --user)

abbr -a js 'jj status'
abbr -a jl 'jj log -r "ancestors(@) | descendants(@) | ancestors(trunk())"'
abbr -a jlb 'jj log -r "ancestors(@) | descendants(@)"'
abbr -a jlh 'jj log -r "mine() & heads(~empty())"'
abbr -a jd 'jj diff'
abbr -a jds 'jj diff --summary'
