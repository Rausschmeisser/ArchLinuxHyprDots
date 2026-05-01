if status is-interactive
    # Commands to run in interactive sessions can go here
end

function fish_prompt
    set_color cyan
    echo -n " "
    set_color blue
    echo -n (prompt_pwd)
    set_color normal
    echo -n " > "
end
