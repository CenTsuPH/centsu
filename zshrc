clear
fastfetch

source ~/.zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Gawing RED yung suggestion para kita sa Black background
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=red'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

PROMPT='%F{black}%K{red} 🪪 %k%f%F{black}%K{white} 💻~ %k%f %F{red}────────────────────────────────%f %F{white}%K{red} %* 🕐 %k%f
%F{red}╰─%f %F{white}❯%f '
alias ls='eza --icons --color=always'
alias ll='eza -l --icons'
