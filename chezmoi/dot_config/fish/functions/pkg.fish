function pkg
    set -g __pkg_list ~/.config/nix-packages.txt
    touch $__pkg_list
    set -l new

    switch "$argv[1]"
        case ''
            cat $__pkg_list
            return

        case shell
            NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#$argv[2..]
            return
        case search
            nh search $argv[2..]
            return
        case rm
            set -l names $argv[2..]
            test (count $names) -gt 0; or begin; echo "usage: pkg rm name..."; return 1; end
            for n in (cat $__pkg_list)
                contains -- $n $names; or set -a new $n
            end
        case '*'
            set new (printf '%s\n' (cat $__pkg_list) $argv | sort -u)
    end

    set -g __pkg_backup (mktemp)
    cp $__pkg_list $__pkg_backup
    printf '%s\n' $new >$__pkg_list.new; and mv $__pkg_list.new $__pkg_list

    rebuild
    set -l code $status
    test $code -eq 0; or __pkg_restore
    set -e __pkg_backup
    return $code
end

function __pkg_restore --on-signal INT --on-signal TERM
    set -q __pkg_backup[1]; or return
    cp $__pkg_backup $__pkg_list.new; and mv $__pkg_list.new $__pkg_list
    rm -f $__pkg_backup
    set -e __pkg_backup
    echo "pkg: restored package list"
end
