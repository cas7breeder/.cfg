# shellcheck shell=bash
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return
# Disable software flow control (ctrl + s / ctrl + q) if shell is interactive
[[ -t 0 ]] && stty -ixon


# --------------------------------------------------------------------
# SOURCES

# Custom bash completion can be added here ~/.local/share/bash-completion/completions/<tool>
# Source bash completion if the file is readable; bash-completion may define its own sudo completion
[ -r /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion
[ -r /usr/share/git/completion/git-prompt.sh ] && . /usr/share/git/completion/git-prompt.sh
# Stub so PS1 never errors if git-prompt.sh is missing
declare -f __git_ps1 >/dev/null || __git_ps1() { :; }

# Enables tab-completion for commands after sudo
complete -cf sudo


# --------------------------------------------------------------------
# ENVIRONMENT

# History
HISTTIMEFORMAT="%F %H:%M "
# In memory
HISTSIZE=50000
# In file
HISTFILESIZE=5000000
# Ignore duplicates and commands starting with space
HISTCONTROL="ignoreboth"
HISTIGNORE="ls:ls -*:ll:pwd:pwd -P:clear:history:git st:git br:vim:vimo"

# Append history after each command
PROMPT_COMMAND='history -a'"${PROMPT_COMMAND:+; $PROMPT_COMMAND}"

# Colors
ORANGE='\[\e[38;5;208m\]'
BOLD_WHITE='\[\e[1;37m\]'
YELLOW='\[\e[1;38;5;227m\]'
RESET='\[\e[0m\]'

PS1="${ORANGE}\u@\h${RESET} ${BOLD_WHITE}\W${RESET}${YELLOW}\$(__git_ps1 ' %s')${RESET} \\$ "

# Move claude config, which is ~/.claude by default
# TODO: uncomment when supported
#export CLAUDE_CONFIG_DIR="$HOME/.config/claude"


# --------------------------------------------------------------------
# SHELL OPTIONS

# Set vi mode
set -o vi
bind -m vi-insert '"\C-l": clear-screen'

# Bash won't get SIGWINCH if another process is in the foreground.
# Enable checkwinsize so that bash will ask the kernel for the terminal size when it regains control
shopt -s checkwinsize

# Enable history appending instead of overwriting when closing the session
shopt -s histappend

# Bash attempts to save all lines of a multiple-line command in the same history entry
shopt -s cmdhist

# Verify expanded commands before running
shopt -s histverify


# --------------------------------------------------------------------
# OTHER MAGIC

# Grant root permission to open GUI apps on X11 display
#xhost +local:root > /dev/null 2>&1


# --------------------------------------------------------------------
# ALIASES

alias ls='ls --color=auto'
alias ll="ls -Alh"
alias grep='grep --color=auto'
# Confirm before overwriting something
alias cp="cp -i"
# Exclude loop devices - cut snap device spam
alias lsblknl="lsblk -e 7"
# Human-readable sizes, include filesystem type
alias df="df -hT"
# Exclude pseudo filesystems
alias dfreal="df -x squashfs -x devtmpfs -x tmpfs"
# Exclude squashfs: used by snap
alias dfnl="df -x squashfs"
# Human-readable sizes
alias du="du -h"
# Show sizes in MiB
alias free="free -m"

alias config="/usr/bin/git --git-dir=$HOME/work/.cfg --work-tree=$HOME"
alias sshc="/usr/bin/git --git-dir=$HOME/work/sshconfig --work-tree=$HOME/.ssh"

alias wlc="wl-copy --type text/plain"
alias wlp="wl-paste"

alias dk="docker"
alias dcs="docker compose"
alias dkcpf="docker container prune -f"

# Make vim nvim
alias vim="/usr/bin/nvim"
alias vimo="/usr/bin/nvim -O . ."

alias gu="/usr/bin/gitui"
alias configu="/usr/bin/gitui -d $HOME/work/.cfg -w $HOME"
alias sshu="/usr/bin/gitui -d $HOME/work/sshconfig -w $HOME/.ssh"

alias pm="pacman"
# Sync repos
alias pmu="sudo pacman -Syu"
# Search for package
alias pms="pacman -Ss"
# Remove package
alias pmr="sudo pacman -Rns"
# Remove unused packages/orphans and their configs (cleanup)
alias pmcl="sudo pacman -Rns \$(pacman -Qqtd)"
# Install a package
alias pmi="sudo pacman -Sy"
# List files created by installing the package
alias pml="pacman -Ql"
# Show the package of file's origin
alias pmo="pacman -Qo"
# List only [e]xplicitly installed packages or dependencies/not found in sync db(s) (e.g. AUR)
alias pmfl="pacman -Qm"
# List installed packages only found in sync dbs
alias pmnl="pacman -Qn"
# List packages explicitly installed
alias pmel="pacman -Qe"
# Search the database for packages containing a specific file:
alias pmf="pacman -F"
# List installed packages
alias pmq="pacman -Qq"

# Update yay packages
alias yu="yay -Syu"

# List dependency tree of a package
alias pt="pactree"
# List which packages depend on a package
alias ptr="pactree -r"

# Claude code aliases
alias clc='pushd "$(mktemp -d /tmp/claude-conv.XXXX)" && /usr/bin/claude "caveman mode on"'
alias cl="/usr/bin/claude"
alias ca="claude agents"

# Tmux new named session <name>
alias tmn="tmux new -s"
# Tmux join a grouped session <name>
alias tmg="tmux new-session -t"

# For human readability
alias sdelta="delta --side-by-side"

alias spt="spotatui"


# --------------------------------------------------------------------
# GLOBAL FUNCTIONS

# Color test/info function
colors() {
    local fgc bgc vals seq0

    printf "Color escapes are %s\n" '\e[${value};...;${value}m'
    printf "Values 30..37 are \e[33mforeground colors\e[m\n"
    printf "Values 40..47 are \e[43mbackground colors\e[m\n"
    printf "Value  1 gives a  \e[1mbold-faced look\e[m\n\n"

    # foreground colors
    for fgc in {30..37}; do
        # background colors
        for bgc in {40..47}; do
            fgc=${fgc#37} # white
            bgc=${bgc#40} # black

            vals="${fgc}${fgc:+;}${bgc}"
            vals=${vals%%;}

            seq0="${vals:+\e[${vals}m}"
            printf "  %-9s" "${seq0:-(default)}"
            printf " ${seq0}TEXT\e[m"
            printf " \e[${vals}${vals:+;}1mBOLD\e[m"
        done
        echo; echo
    done
}

lfcd () {
    # `command` is needed in case `lfcd` is aliased to `lf`
    cd "$(command lf -print-last-dir "$@")"
}

# DIR diffs
# delta side-by-side version
ddelta() {
    # For human readability resolving directory changes
    # diff flags: --exclude= repeat for node_modules, etc

    diff -ruN --exclude=.git "$1" "$2" | delta --side-by-side --navigate
}

# diffnav version
dnav() {
    diff -ruN "$1" "$2" | diffnav
}


# --------------------------------------------------------------------
# KEYBINDINGS

bind '"\C-o":"lfcd\C-m"'

# GUI sudo password prompt for non-tty contexts (e.g. Claude Code). Use: sudo -A <cmd>
export SUDO_ASKPASS="$HOME/.local/bin/sudo-askpass"

# Make claude code draw on the main screen
export CLAUDE_CODE_DISABLE_ALTERNATE_SCREEN=1

# Arch claude-code wrapper sets DISABLE_UPDATES=1; keep plugin auto-update working
export FORCE_AUTOUPDATE_PLUGINS=1
