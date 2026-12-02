# mono: path, git branch, exit status. Greys only.
#
#  ~/dotfiles  main *
#  ›

ZSH_THEME_GIT_PROMPT_PREFIX=" %F{8}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY=" *"
ZSH_THEME_GIT_PROMPT_CLEAN=""

PROMPT=$'\n''%B%F{15}%~%f%b$(git_prompt_info)
%(?.%F{7}.%K{15}%F{0} %? %k%f%F{15} )›%f '
RPROMPT=''
