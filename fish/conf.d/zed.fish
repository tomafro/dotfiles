# for type in fish rb js clj cljc bb go rs sh bash json xml yaml text textile md erb bats toml rake css scss less astro mdx
#   duti -s com.microsoft.VSCode .{$type} all
# end

for type in fish rs
  duti -s dev.zed.Zed .{$type} all
end

dotfiles-link "$DOTFILES_PATH/zed" "$HOME/.config/zed"
