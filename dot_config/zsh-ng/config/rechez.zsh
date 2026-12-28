# Update shared dotfiles, then run the checkout's post-apply steps.
rechez() {
  local source_dir
  source_dir=$(chezmoi source-path) || return
  git -C "$source_dir" pull --ff-only || return
  chezmoi apply || return
  sh "$source_dir/post-apply.sh"
}
