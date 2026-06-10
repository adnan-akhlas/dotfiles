alias ff="fastfetch"
alias code="zeditor -n"
alias i="paru -S"
alias s="paru -Ss"
alias u="paru -Syu"
alias d="paru -Rns"
alias y="yazi"
alias cd="z"

# Replace ls with eza
alias ll='eza -al --color=always --group-directories-first --icons' # preferred listing
alias ls='eza -a --color=always --group-directories-first --icons'  # all files and dirs
alias lt='eza -T --color=always --group-directories-first --icons' # tree listing
alias lta='eza -aT --color=always --group-directories-first --icons' # tree listing all
alias l.="eza -a | grep -e '^\.'"                                   # show only dotfiles
