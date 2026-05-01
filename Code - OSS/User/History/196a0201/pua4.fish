if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_prompt
    set -U fish_color_command green
    set -U fish_color_error red
    set -U fish_color_param cyan
    set_color blue
    echo -n " "
    set_color white
    echo -n (prompt_pwd)
    set_color blue
    echo -n " > "
end

function update
    sudo pacman -Syu
end

function proj
    cd ~/Projects
end
