set -g fish_greeting
set -gx EDITOR nvim
set -gx BAT_THEME ansi
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"

if status is-interactive
    command -q starship; and starship init fish | source
    command -q zoxide; and zoxide init fish --cmd cd | source
    command -q fzf; and fzf --fish | source
    set -gx FZF_DEFAULT_OPTS "--color=bw --border --height=40%"

    # monochrome syntax highlighting
    set -g fish_color_command white --bold
    set -g fish_color_param brwhite
    set -g fish_color_quote brblack
    set -g fish_color_error white --underline
    set -g fish_color_autosuggestion brblack
    set -g fish_color_comment brblack

    alias ls 'eza --group-directories-first'
    alias ll 'eza -l --git --group-directories-first'
    alias la 'eza -la --git --group-directories-first'
    alias tree 'eza --tree'
    alias cat 'bat -p'
    abbr -a y yazi
    abbr -a up 'sudo pacman -Syu'
    abbr -a in 'sudo pacman -S'
    abbr -a rm 'rm -I'
end
