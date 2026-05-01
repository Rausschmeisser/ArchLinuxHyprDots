# if status is-interactive
#     # Commands to run in interactive sessions can go here
# end

# function fish_prompt
#     set -U fish_color_command green
#     set -U fish_color_error red
#     set -U fish_color_param cyan
#     set_color blue
#     echo -n " "
#     set_color white
#     echo -n (prompt_pwd)
#     set_color blue
#     echo -n " > "
# end

function update
     sudo pacman -Syu
 end

function proj
     cd ~/Projects
end

function doc
     cd ~/Dokumente
end

function pic

     cd ~/Bilder
end

function downloads
     cd ~/Downloads
end

function list
    ls -a
end

function shutdown
     sudo shutdown -h now
end

function reboot
     sudo reboot
end

function restart
     sudo reboot
end

function config
     cd ~/.config
end

# ====== ENVIRONMENT ======
set -Ux EDITOR "code --wait"
set -Ux VISUAL "code --wait"
set -Ux BROWSER firefox

# ====== PATH ======
fish_add_path ~/.local/bin
fish_add_path ~/.cargo/bin

# ====== COLORS ======
set -U fish_color_command blue --bold
set -U fish_color_param blue --italics
set -U fish_color_error red
set -U fish_color_quote yellow
set -U fish_color_operator magenta

# ====== PROMPT ======
function fish_prompt
    set_color blue
    echo -n " "  # Arch Logo

    set_color white
    echo -n (prompt_pwd)

    # Git Infos
    set_color white
    echo -n (fish_git_prompt)

    set_color blue
    echo -n " > "
    set_color normal
end

# ====== ABBREVIATIONS ======
abbr -a gco 'git checkout'
abbr -a gs 'git status'
abbr -a ga 'git add .'
abbr -a gc 'git commit -m'
abbr -a gp 'git push'
abbr -a gl 'git pull'

# Code OSS
abbr -a c 'code .'
abbr -a ce 'code'

# browser
abbr -a browser 'firefox'
abbr -a web 'firefox'

# music
abbr -a music 'spotify-launcher'

# ====== FZF ======
set -Ux FZF_DEFAULT_COMMAND 'fd --type f'
set -Ux FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND

# ====== AUTOPAIRS ======
# Wird durch Fisher Plugin aktiviert

# ====== WELCOME MESSAGE ======
function fish_greeting
    set_color blue
    #fastfetch
    set_color white
end
