# zsh + Oh My Zsh, monochrome. See DESIGN.md.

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
export LS_COLORS="di=1:ln=4:ex=1:or=7"   # weight and underline instead of colour
export FZF_DEFAULT_OPTS="--color=bw --height=40% --layout=reverse --border=rounded"

# Aliases
if command -v eza >/dev/null; then
  alias ls="eza --group-directories-first --color=never"
  alias ll="eza -l --group-directories-first --git --color=never"
  alias la="eza -la --group-directories-first --git --color=never"
  alias tree="eza --tree --color=never"
fi
command -v bat >/dev/null && alias cat="bat --style=plain --paging=never"
command -v zoxide >/dev/null && alias cd="z"
alias md="glow"

# Plugins installed from pacman (not OMZ-managed)
for p in zsh-autosuggestions zsh-syntax-highlighting; do
  f=/usr/share/zsh/plugins/$p/$p.zsh
  [ -r "$f" ] && source "$f"
done

# Monochrome suggestions and highlighting
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='none'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=15,underline'
ZSH_HIGHLIGHT_STYLES[command]='fg=15,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=15,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=15,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=15,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=15,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=7,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=7,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=8'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=8'
ZSH_HIGHLIGHT_STYLES[comment]='fg=8,italic'

# Stats on every new terminal
if [[ -o interactive && -z "$NO_FETCH" ]] && command -v fastfetch >/dev/null; then
  fastfetch
fi
