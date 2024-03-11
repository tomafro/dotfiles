function work_repo
  set repoTopLevel (git rev-parse --show-toplevel 2>/dev/null || jj log -r @ --no-graph 2>/dev/null)

  if [ "$repoTopLevel" != "" ]
    if [ "$repoTopLevel" != "$workRepoLastPath" ]
      set --global workRepoLastPath "$repo"
      set --local origin (git remote get-url origin 2>/dev/null || jj git remote list | rg origin 2>/dev/null)

      if [ "$origin" != "" ]
        set --local name (string match -r "(?:github.com[/:])(.*?)(?:\.git)?\Z" $origin)
        set --global workRepoLastName $name[2]
      else

        set --global workRepoLastName (pwd)
      end
    end
    echo "$workRepoLastName"
  end
end
