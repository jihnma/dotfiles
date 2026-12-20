# Dotfiles

macOS configs, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Install

Needs [Homebrew](https://brew.sh), which also brings in git via the Xcode Command Line Tools.

```sh
git clone https://github.com/jihnma/dotfiles ~/.files
cd ~/.files
brew bundle
stow .
mise install
```

`stow .` refuses to overwrite files that already exist: move them out of the way first.

## Git identity

Not in this repo. Git refuses to commit until you create `~/.config/git/config.local`:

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

`signingkey` is the public key of an SSH key in 1Password, also added to GitHub as a Signing Key.

## Fonts

My preferred fonts:

- [LythMonoSquare Nerd Font](https://github.com/why-trv/LythMono) for the terminal. Take the Nerd Font build, which has the prompt icon.
- [Murecho](https://github.com/positype/Murecho-Project) for Japanese.
