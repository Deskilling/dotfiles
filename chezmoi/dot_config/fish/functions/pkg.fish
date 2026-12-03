function pkg
    set -lx NIXPKGS_ALLOW_UNFREE 1
    set -l names $argv[2..]

    switch "$argv[1]"
        case add
            nix profile add --impure nixpkgs#$names
        case rm remove
            nix profile remove $names
        case ls list
            nix profile list | grep -oP '^Name:\s+\K.*'
        case u upgrade
            nix profile upgrade --impure --all
        case s shell
            nix shell --impure nixpkgs#$names
        case search
            nh search $names
        case '*'
            echo "usage: pkg add|rm|ls|u|s|search [name...]"
            return 1
    end
end
