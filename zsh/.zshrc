# zsh + Oh My Zsh. Grey base with soft ANSI colours. See DESIGN.md.

export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM="$HOME/.config/zsh/custom"
ZSH_THEME="mono"
DISABLE_AUTO_UPDATE="true"
DISABLE_MAGIC_FUNCTIONS="true"
COMPLETION_WAITING_DOTS="false"
HIST_STAMPS="yyyy-mm-dd"

plugins=(git fzf sudo zoxide)

source "$ZSH/oh-my-zsh.sh"

# History
HISTSIZE=50000
SAVEHIST=50000
setopt hist_ignore_all_dups hist_reduce_blanks share_history

# Environment
export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"
export BAT_THEME="ansi"
export LS_COLORS="di=1;34:ln=36:ex=1;32:or=1;31:mi=31:so=35:pi=33:bd=33:cd=33:*.tar=31:*.zip=31:*.gz=31:*.zst=31:*.xz=31:*.png=35:*.jpg=35:*.svg=35:*.mp4=35:*.mp3=36:*.md=33"
export FZF_DEFAULT_OPTS="--height=40% --layout=reverse --border=rounded --color=fg:7,bg:-1,hl:2,fg+:15,bg+:0,hl+:10,info:8,prompt:4,pointer:2,marker:2,spinner:8,header:8,border:8"

# Aliases
if command -v eza >/dev/null; then
  alias ls="eza --group-directories-first --color=auto"
  alias ll="eza -l --group-directories-first --git --color=auto"
  alias la="eza -la --group-directories-first --git --color=auto"
  alias tree="eza --tree --color=auto"
fi
command -v bat >/dev/null && alias cat="bat --style=plain --paging=never"
command -v zoxide >/dev/null && alias cd="z"
alias md="glow"

# Plugins installed from pacman (not OMZ-managed)
for p in zsh-autosuggestions zsh-syntax-highlighting; do
  f=/usr/share/zsh/plugins/$p/$p.zsh
  [ -r "$f" ] && source "$f"
done

# Suggestions and syntax highlighting: green = valid command, red = unknown
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='none'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=1,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=2'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=2'
ZSH_HIGHLIGHT_STYLES[alias]='fg=2'
ZSH_HIGHLIGHT_STYLES[function]='fg=2'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=2'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=2,italic'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=5'
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=5'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=5'
ZSH_HIGHLIGHT_STYLES[path]='underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=4'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=6'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=6'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=3'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=3'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=3'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=5'
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]='fg=6'
ZSH_HIGHLIGHT_STYLES[assign]='fg=4'
ZSH_HIGHLIGHT_STYLES[comment]='fg=8,italic'

# Stats on every new terminal
if [[ -o interactive && -z "$NO_FETCH" ]] && command -v fastfetch >/dev/null; then
  fastfetch
fi
