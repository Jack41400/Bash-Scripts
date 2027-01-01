#!/usr/bin/env bash
# Start up tmux windows
main=$(tmux new-session -d -s base -x "$(tput cols)" -y "$(tput lines)" -P -F '#{pane_id}')

# Layout: names windows and splits them to preference.
# Fills bottom of terminal
bottom=$(tmux split-window -v -d -l 20% -t "$main" -P -F '#{pane_id}')
# Top of two in right column
right=$(tmux split-window -h -d -l 35% -t "$main" -P -F '#{pane_id}')
# Bottom of two in right column
lower=$(tmux split-window -v -d -l 38% -t "$right" -P -F '#{pane_id}')

# Commands: runs the commands wanted in each of the windows they belong.
# Runs 'fastfetch' in top right pane
tmux send-keys -t "$right" 'clear; fastfetch --logo arch_small' Enter
# Runs 'tree' for '~/Projects/' folder to 2 subfolders
tmux send-keys -t "$lower" 'clear; tree -L 2 --dirsfirst -I ".git|node_modules|__pycache__|.venv" ~/Projects' Enter
# Runs a monitor program tracking RAM Usage and Storage
tmux send-keys -t "$bottom" "watch -d -n -2 'free -h; df -h /'" Enter

tmux attach -t base
