# Single source of truth for colours and fonts.
# Edit here, then run ./theme/generate.sh to update every tool.

bg0=000000   # desktop, lock, login background
bg1=121212   # bar, terminal background
bg2=1a1a1a   # menus, notifications, popups
bg3=242424   # hover, selected row
line=2e2e2e  # inactive border, separators
mute=5c5c5c  # inactive text, empty workspaces
fg2=a0a0a0   # secondary text
fg1=d4d4d4   # primary text
fg0=f2f2f2   # active border, focus, emphasis

font_ui="JetBrainsMono Nerd Font"
font_term="JetBrainsMono Nerd Font"

# Terminal ANSI colours (kitty only; the rest of the desktop stays grey).
# Soft, slightly desaturated so they sit quietly on the bg1 background.
#            normal  bright
term_red=(   d98a8a  e8a3a3 )
term_green=( 9cc48a  b2d6a1 )
term_yellow=(d9c08a  e6d1a3 )
term_blue=(  8aa8d9  a3bde6 )
term_magenta=(b89ad9 cab0e6 )
term_cyan=(  8ac4c4  a3d6d6 )
