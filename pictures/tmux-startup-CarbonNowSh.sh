#!/bin/sh

# Author: Roland Benz
# Date: 24. Nov. 2018

# Run script with:
# $ . tmux-startup sessionname

# Detach Tmux with:
# Ctrl-B d

# Ask about running Tmux sessions
# $ tmux -ls

# Reattach Tmux session
# $ tmux attach-session -t sessionname

# End Tmux session
# $ tmux kill-session -t sessionname

tmux new-session -s "$1" -n '1-MC' 'mc' \; \  # tmux new-session: creates a new session 
new-window -n '1-B1' \; \                     # -s "$1": assigns command line argument 
  select-pane -t 0 \; \                       #          as session name
  send-keys "cd $HOME" C-m \; \               # -n '1-MC': creates first window 
new-window -n '2-B1' \; \                     #             with name 1-MC
  select-pane -t 0 \; \                       # 'mc': starts terminal app MC
  split-window -h -p 50 \; \                  # new-window: creates a second window
    select-pane -t 0 \; \                     # -n '1-B1': with name 1-B1
    send-keys "cd $HOME" C-m \; \             # select-pane -t 0: selects split 0
    select-pane -t 1 \; \                     # send keys: to send a shell command
    send-keys "cd $HOME" C-m \; \             # 
new-window -n '2-B2' \; \                     #
  select-pane -t 0 \; \                       #  
  split-window -h -p 50 \; \                  # split-window: creates new pane (window split)
    select-pane -t 0 \; \                     # -h -p 50: on the right side, size=50%
    send-keys "cd $HOME" C-m \; \             #
    select-pane -t 1 \; \                     # That goes on until you have enough
    send-keys "cd $HOME" C-m \; \             # windows and panes to do your work
new-window -n '2-C1' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C2' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C3' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C4' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C5' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C6' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C7' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
new-window -n '2-C8' \; \
  select-pane -t 0 \; \
  split-window -h -p 35 \; \
    select-pane -t 0 \; \
    send-keys 'vim' C-m \; \
    send-keys ":Explore $HOME" C-m \; \
    send-keys ":lcd $HOME" C-m \; \
    select-pane -t 1 \; \
    send-keys "cd $HOME" C-m \; \
select-window -t '1-MC' \; \                  # select-window -t window name:
  select-pane -t 0  \; \                      #   selects this window
attach-session -t "$1" \;                     # attach-session: move Tmux session
                                              #      from shell to foreground

