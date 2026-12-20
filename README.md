# Dotfiles

macOS configs, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Install

```sh
git clone https://github.com/jihnma/dotfiles ~/.files
cd ~/.files
brew bundle
stow .
mise install
```

`stow .` refuses to overwrite files that already exist: move them out of the way first.

## Git identity

Kept out of this repo on purpose. `user.useConfigOnly = true` makes git refuse to commit until you supply one, so create `~/.config/git/config.local`:

```ini
[user]
	name = Your Name
	email = 12345+you@users.noreply.github.com
	signingkey = ssh-ed25519 AAAA…
[gpg]
	format = ssh
[gpg "ssh"]
	program = /Applications/1Password.app/Contents/MacOS/op-ssh-sign
[commit]
	gpgsign = true
```

Commits are signed with an SSH key kept in 1Password (Settings → Developer → SSH agent). `signingkey` is the key's public half; add it to GitHub as a Signing Key so commits show as Verified.
