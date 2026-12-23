if status is-interactive
    set -U fish_greeting ""
    set -gx STARSHIP_CONFIG ~/.config/starship/nora.toml

    starship init fish | source
    fish_config theme choose default


    alias ls="eza --icons=always --group-directories-first"
    alias la="eza --all --icons=always --group-directories-first"
    alias ll="eza --long --all --git --icons=always --group-directories-first"
    alias tree="eza --tree --icons"
    alias dev="nix develop -c fish"
end

# user additions kept from previous config
fish_add_path $HOME/.opencode/bin
fish_add_path $HOME/.local/bin
alias ..='cd ..'
alias ...='cd ../..'
alias update='yay -Syu'
alias sortdl='~/bin/sortier-downloads.sh'

# show fastfetch when a new foot terminal opens
if status is-interactive; and test "$TERM" = foot; and not set -q FASTFETCH_DONE
    set -gx FASTFETCH_DONE 1
    fastfetch
end
