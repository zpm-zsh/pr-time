# Plugin for ZSH who display current time

Plugin creates a global variable with the current time that can be displayed in prompts.
The time comes from a prompt escape (`%D{...}`), so no external command is run.

### Example

```sh
PROMPT='$pr_time ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_TIME_FORMAT` | `%D{%H:%M:%S}` | Prompt escape for the time; use strftime inside `%D{...}` |

## Installation

### This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors)

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin.
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-time
```
* After that, add `pr-time` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-time` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-time` into your `.zshrc`
