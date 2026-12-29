function fish_right_prompt
    set prompt (set_color blue)

    if set -q VIRTUAL_ENV_PROMPT
        set -a prompt '[venv]'
    end

    if set -q IN_NIX_SHELL
        set -a prompt '[nix]'
    end

    if set -q fish_private_mode
        set -a prompt '[private]'
    end

    if contains -- --final-rendering $argv
        set -a prompt (set_color brblack) (date '+%m-%d %T')
    end

    echo $prompt
end
