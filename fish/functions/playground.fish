function playground
  # set -q argv[1] && test -n $argv[1] && set revision $argv[1] || set revision "@"

  if set -q argv[1] && test -n $argv[1]
    set revision $argv[1]
  else
    set revision "@"
  end

  echo "Revisiosn: $revision"
end
