alias c='printf "\e[H\e[2J"'

# Better ls
alias ls='eza --icons auto'

# Detailed listing
alias ll='eza -lh --icons --git'

# Detailed listing including hidden files
alias la='eza -lah --icons auto --git'

# Tree view
alias tree='eza --tree --icons auto'

# Reuse ls completions for eza (avoids defining a separate completion function)
compdef eza=ls

# Better cat
alias cat='batcat'
alias bat='batcat'

# =========================================================
# Core utilities
# =========================================================

alias grep='grep --color=auto' # not aliased to rg: its flags differ (e.g. rg -r is --replace)
alias diff='diff --color=auto'
alias df='df -h'

# =========================================================
# Navigation
# =========================================================

alias -- -='cd -' # -- prevents - being parsed as a flag; cd - jumps to previous directory

lf() { # zsh follow lf navigation
	local tmp dir
	tmp=$(mktemp)
	command lf -last-dir-path="$tmp" "$@"
	if [ -f "$tmp" ]; then
		dir=$(cat "$tmp")
		rm -f "$tmp"
		[ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
	fi
}

# =========================================================
# Editor
# =========================================================

alias vi='nvim'

# =========================================================
# Git
# =========================================================

alias glog='PAGER="less -F -X" git log' # -F quit if one screen, -X no clear on exit
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'

alias superlinode="ssh root@192.53.167.126"
alias linode='ssh rickd@192.53.167.126'
alias tinker="ssh bill@192.168.128.59"

alias hostinger='ssh ricd@31.97.149.216'
alias hostingeroot='ssh root@31.97.149.216'

alias ...='cd ../..'

alias out='systemctl suspend'

# alias tree='tree --gitignore'
alias hist='history | grep '

alias reboot='reboot --no-wall'
alias shutdown='shutdown now'
# alias work="git diff --name-only | xargs vi -p"
alias ventoy='/home/rick/.local/bin/ventoy-1.0.88-linux/ventoy-1.0.88/VentoyGUI.x86_64'
alias xo='xdg-open '
alias rm='gio trash'
alias brm='/usr/bin/rm'
alias drone='drone.py && ./clean.sh && rm clean.sh'
