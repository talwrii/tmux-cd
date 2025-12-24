#!/usr/bin/env zsh

# tmux-cd - Navigate to tmux pane directories
# Usage: tmux-cd <session:window.pane>

tmux-cd() {
    local pane_target="${1:-}"
    if [[ -z "$pane_target" ]]; then
        echo "Usage: tmux-cd <session:window.pane>"
        echo "Example: tmux-cd mysession:1.0"
        return 1
    fi
    
    local current_path
    if ! current_path=$(tmux display-message -t "$pane_target" -p '#{pane_current_path}' 2>/dev/null); then
        echo "Error: Could not get path from pane '$pane_target'"
        echo "Make sure tmux is running and the pane exists"
        return 1
    fi
    
    if [[ -n "$current_path" && -d "$current_path" ]]; then
        cd "$current_path"
        echo "cd to: $current_path"
    else
        echo "Error: Invalid or non-existent directory: $current_path"
        return 1
    fi
}

# Convenient alias
alias tcd='tmux-cd'

# Tab completion
if [[ -n "${ZSH_VERSION:-}" ]]; then
    _tmux-cd() {
        if command -v tmux >/dev/null 2>&1; then
            local panes=($(tmux list-panes -a -F '#{session_name}:#{window_index}.#{pane_index}' 2>/dev/null || true))
            compadd $panes
        fi
    }
    compdef _tmux-cd tmux-cd tcd
fi
