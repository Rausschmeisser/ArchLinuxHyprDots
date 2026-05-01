if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_prompt
    set_color blue
    echo -n " "
    set_color white
    echo -n (prompt_pwd)
    set_color blue
    echo -n "|"
    set_color white
    echo -n "> "
end
