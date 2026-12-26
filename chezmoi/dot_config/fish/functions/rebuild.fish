function rebuild
    set -l repo ~/dotfiles
    set -l host (hostname)
    set -l update 0
    contains -- --update $argv; and set update 1

    # stage everything to stop nix fuckery
    git -C $repo add -A

    # #yolo stage 1 check for new files
    set -l app (chezmoi status --source $repo/chezmoi 2>/dev/null | string match -r '^[^ ].*')
    if test (count $app) -gt 1
        set_color green; echo "HAB GNOMEHD ANGERUFFEN DAS WÜRDE CHEZMOI HINZUFÜGEN:"; set_color normal
        printf '%s\n' $app
        read -n 1 -P "[s]ave to dotfiles, [d]rop (overwrite), [c]ancel? " choice
        switch $choice
            case s
                chezmoi re-add --source $repo/chezmoi
            case d
                chezmoi apply --force --source $repo/chezmoi
            case '*'
                echo cancelled
                return 1
        end
    end

    # stage 2 neue changed files
    set -l pending (chezmoi status --source $repo/chezmoi 2>/dev/null | string match -r '^ \S.*')
    if test (count $pending) -gt 0
        set_color yellow; echo "HAB GNOMEHD ANGERUFFEN DAS WÜRDE CHEZMOI ÄNDERN:"; set_color normal
        printf '%s\n' $pending
    end

    # stage 3 diffs ig
    if test $update -eq 1
        nvfetcher -c $repo/nixos/pkgs/nvfetcher.toml -o $repo/nixos/pkgs/_sources
        or return 1

        # rb first then switch €€€
        nh os build --update $repo/nixos#$host -- --impure
        and nh os switch --ask $repo/nixos#$host -- --impure
    else
        nh os switch --ask $repo/nixos#$host -- --impure
    end
end
