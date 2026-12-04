# mono: path, git branch, exit status. Grey base; green/red arrow for last exit.
#
#  ~/dotfiles  main *
#  ›

ZSH_THEME_GIT_PROMPT_PREFIX=" %F{5}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY=" %F{3}*"
ZSH_THEME_GIT_PROMPT_CLEAN=""

PROMPT=$'\n''%B%F{4}%~%f%b$(git_prompt_info)
%(?.%F{2}.%F{1}%? )›%f '
RPROMPT=''
