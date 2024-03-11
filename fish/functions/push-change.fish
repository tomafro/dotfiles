function first-val
  for val in $argv
    if test "$val" != ""
      echo $val
      break
    end
  end
end

function push-change
  set -l revision (first-val $argv[1] "@")

  jj log --revisions $revision  -T 'separate(" ", change_id.shortest(8), local_branches)' --no-graph
end
