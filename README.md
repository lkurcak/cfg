#### configs
- [ghostty](#ghostty)
- [git](#git)
- [nu](#nu)
- [nvim](https://github.com/lkurcak/nvim)
- [powershell](#powershell)
- [tmux](./.tmux.conf)
- [zsh](#zsh)

---

#### ghostty

`~/.config/ghostty/config.ghostty`
```
theme = Builtin Dark
cursor-style-blink = false
shell-integration-features = no-cursor
```

#### git

|command|action|
|---|---|
|`git s`|show status|
|`git l`|show commit history|
|`git last`|show last commit|
|`git c`|short for commit|
|`git co`|short for checkout|
|`git b`|short for branch|
|`git bd`|short for branchdiff: branches against a base|

The commands and settings are in [`git/config`](./git/config), which `~/.gitconfig` includes:

```sh
git config --global --add include.path '~/repos/cfg/git/config'
```

`git bd` lists each branch, and how far it's ahead of the base and behind it:

<img width="602" height="92" alt="image" src="https://github.com/user-attachments/assets/077b19eb-2772-49b5-9e4f-67e91d1efde7" />

#### nu

To edit the config set the editor and type `config nu`:
```sh
$env.config.buffer_editor = "nvim"
config nu
```
then paste in:
```nu
$env.config.buffer_editor = "nvim"
$env.config.show_banner = false
$env.config.edit_mode = "vi"
$env.config.history.file_format = "sqlite"

$env.config.keybindings ++= [
  {
    name: "ctrl-h-as-backspace"
    modifier: control
    keycode: char_h
    mode: vi_insert
    event: { edit: backspace }
  }
]

alias vi = nvim
```

#### powershell

[`powershell/profile.ps1`](./powershell/profile.ps1) is all of the profile (`$PROFILE`), which
holds one line. Windows runs no profile until its scripts are allowed.

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
New-Item -ItemType Directory -Force (Split-Path $PROFILE)
Add-Content $PROFILE '. "$HOME\repos\cfg\powershell\profile.ps1"'
```

#### zsh
```
nvim ~/.zshrc
```
```
export EDITOR="nvim"

alias vi="nvim"

bindkey -v
bindkey '^P' history-search-backward
bindkey '^N' history-search-forward
```
