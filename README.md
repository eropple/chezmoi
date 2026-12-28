# Shared dotfiles

Chezmoi source: `~/.chezmoi`. Remote: `git@github.com:eropple/chezmoi.git`.

Read [AGENTS.md](AGENTS.md) for setup on a new machine, daily syncing, adding files, local overrides, secrets policy, and recovery.

After these dotfiles are applied and a new Zsh session is started, `rechez` fast-forward updates this checkout, applies dotfiles, then runs the checkout's `post-apply.sh` (`mise install` from home and `polytoken update`). It stops on failure. Review changes before running it; it applies them without a separate preview.

Shared operational guides live in [knowledge-base/](knowledge-base/), starting with [setting up a local K3s development cluster](knowledge-base/local-k3s-development-cluster.md). These are documentation for agents and operators, not automatic provisioning, and are excluded from chezmoi deployment.

`~/.zshrc` is intentionally unmanaged. Merge [examples/zshrc](examples/zshrc) into it only after shared files are deployed and existing configuration is backed up.

Configuration deployment does not install applications or plugins. No automatic installation hooks are included. The original `~/dotfiles-ng` should remain intact during migration.
