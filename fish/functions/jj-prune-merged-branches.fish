function _github-merged-commits-and-branches
  gh pr list --state merged --limit 1000 --json headRefOid,headRefName --template "{{range .}}{{println .headRefOid .headRefName}}{{end}}"
end

function jj-prune-merged-branches
  set commitsAndBranches (_github-merged-commits-and-branches)
  for line in $commitsAndBranches
    set commitAndBranch (string split " " $line)
    set commit $commitAndBranch[1]
    set branch $commitAndBranch[2]
    if jj log -r "visible_heads() & $commit & $branch"
      echo "Forgetting branch $branch"
      jj branch forget $branch
      echo "Abandoning branch commits"
      jj abandon -r "ancestors($commit) ~ ancestors(visible_heads() ~ $commit)"
    end
  end
end
