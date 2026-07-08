#
# ~/.bashrc
#

case $- in
  *i*) ;;
    *) return;;
esac

########################################################################################################################################################################################################

export PS1='\[\e[0;31m\]┌──(\[\e[1;32m\]\u@\H\[\e[0;31m\])⚡\[\e[0;31m\][\[\033[1;37m\]\w\[\e[0;31m\]]\n\[\e[0;31m\]└─➤\[\e[1;36m\]\[\e[1;36m\]# \[\e[0m\]' 

# Normal Bash
# export PS1='\[\e[1;38;5;244m\]\t \[\e[1;36m\]\u@\H⚡\[\e[1;33m\]\w \[\e[1;36m\]\$ \[\e[0m\]' 

# Alpine Linux / ash
# export PS1='\[\e[1;38;5;244m\]$(date +%H:%M:%S) \[\e[1;36m\]\u@\H \[\e[1;33m\]\w \[\e[1;36m\]\$ \[\e[0m\]'

# Termux (without user@host)
# export PS1='\[\e[1;38;5;244m\]\t \[\e[1;33m\]\w \[\e[1;36m\]\$ \[\e[0m\]'

# Minimal without path to working directory (~ $)
# export PS1='\[\e[1;33m\]\W \[\e[1;36m\]\$ \[\e[0m\]'

########################################################################################################################################################################################################

export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

bind '"\e[A": history-search-backward' 2>/dev/null
bind '"\e[B": history-search-forward' 2>/dev/null

HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s checkwinsize
shopt -s globstar

########################################################################################################################################################################################################

#############################
## Warn about root shells! ##
#############################

if [ `id -u` -eq 0 ]; then 
  start="\033[1;37;41m"
  end="\033[0m"
  printf "\n"
  printf "  $start                                                                       $end\n"
  printf "  $start  WARNING: You are in a root shell. This is probably a very bad idea.  $end\n"
  printf "  $start                                                                       $end\n"
  printf "\n"
fi

########################################################################################################################################################################################################

# Setup git author
[ -f ~/.gitconfig ] || ! which git >/dev/null || git config --global --edit

########################################################################################################################################################################################################

# Send command output to qbin.io for quick & easy sharing (stored for 14 days)
# Usage: echo "Hello World" | qbin
alias qbin="curl https://qbin.io -s -T -"

# Upload bigger & binary files to transfer.sh (stored for 14 days)
# transfer anything.tar.gz
transfer() { if [ $# -eq 0 ]; then echo -e "No arguments specified. Usage:\necho transfer /tmp/test.md\ncat /tmp/test.md | transfer test.md"; return 1; fi; tmpfile=$( mktemp -t transferXXX ); if tty -s; then basefile=$(basename "$1" | sed -e 's/[^a-zA-Z0-9._-]/-/g'); curl --progress-bar --upload-file "$1" "https://transfer.sh/$basefile" >> $tmpfile; else curl --progress-bar --upload-file "-" "https://transfer.sh/$1" >> $tmpfile ; fi; cat $tmpfile; rm -f $tmpfile; }

########################################################################################################################################################################################################

alias grep="grep --color=always"
which ag >/dev/null || alias ag="grep -rn"
alias yq="python3 -c 'import sys, yaml, json; json.dump(yaml.load(sys.stdin), sys.stdout, indent=2)' | jq"
alias pw='bash -c '"'"'echo `tr -dc $([ $# -gt 1 ] && echo $2 || echo "A-Za-z0-9") < /dev/urandom | head -c $([ $# -gt 0 ] && echo $1 || echo 30)`'"'"' --'

########################################################################################################################################################################################################

[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

########################################################################################################################################################################################################

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

if [ -f ~/.bash_exports ]; then
    . ~/.bash_exports
fi

########################################################################################################################################################################################################

clear
neofetch

########################################################################################################################################################################################################


