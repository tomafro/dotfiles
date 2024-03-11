function get-jj-push-branch
  if set -q argv[1] && test -n $argv[1]
    set revision $argv[1]
  else
    set revision "@"
  end

  echo "push-$(jj log -T "change_id.short(12)" --limit 1 --no-graph --revisions $revision)"
end
