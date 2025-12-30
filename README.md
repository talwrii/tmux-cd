# tmux cd
Go to the current directory of the shell open n another tmux pane.

## Motivation
I am often doing things in one pane (like editing a file) and want to do something in another pane

## Installation
This needs to be a shell script. I use zsh partly because it has a nice system for plugins.

You can install this with zinit by adding this to your .zshrc

```bash
zinit load talwrii/tmux-cd
```

## Usage
```
tmux-cd path
```

