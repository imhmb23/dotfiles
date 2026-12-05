# fzf (installed in ~/.fzf)
case ":$PATH:" in *":$HOME/.fzf/bin:"*) ;; *) export PATH="$HOME/.fzf/bin:$PATH" ;; esac
export FZF_DEFAULT_OPTS_FILE="$HOME/.fzfrc"
command -v fzf >/dev/null && eval "$(fzf --bash)"   # Ctrl+R, Ctrl+T, Alt+C
export EDITOR=nvim
printf '\e[1 q'   # blinking block cursor
