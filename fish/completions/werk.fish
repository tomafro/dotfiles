# Disable file completions by default
complete -c werk -f

# Subcommands
complete -c werk -n __fish_use_subcommand -a cd -d 'Change path to repository, cloning first if needed'
complete -c werk -n __fish_use_subcommand -a clone -d 'Clone a repository from GitHub'
complete -c werk -n __fish_use_subcommand -a create -d 'Create a new repository locally and on GitHub'
complete -c werk -n __fish_use_subcommand -a list -d 'List repositories'
complete -c werk -n __fish_use_subcommand -a current -d 'Print org/repo for the current directory'
complete -c werk -n __fish_use_subcommand -a path -d 'Print path to repo (without cloning)'
complete -c werk -n __fish_use_subcommand -a completions -d 'Output shell completions'
complete -c werk -n __fish_use_subcommand -a help -d 'Show help message'

# Project completions for cd and path
complete -c werk -n '__fish_seen_subcommand_from cd path' -a '(werk list)'
# Project completions for clone (remote only, exclude local)
complete -c werk -n '__fish_seen_subcommand_from clone' -a '(werk list --remote)'
# Org completions for create
complete -c werk -n '__fish_seen_subcommand_from create' -a '(werk list | string replace -r "/.*" "/" | sort -u)'

# List flags
complete -c werk -n '__fish_seen_subcommand_from list' -l remote -d 'List remote repositories'
complete -c werk -n '__fish_seen_subcommand_from list' -l all -d 'List both local and remote repositories'
complete -c werk -n '__fish_seen_subcommand_from list' -l org -d 'List repositories for a specific org' -r
complete -c werk -n '__fish_seen_subcommand_from list' -l refresh -d 'Bypass cache when fetching remote repositories'
