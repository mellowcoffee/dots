### ALIASES ###
alias ll="ls -o --almost-all --group-directories-first --human-readable"
alias ls="ls --color=auto"
alias grep="grep --color=auto"

have() { command -v "$1" >/dev/null 2>&1; }

have bat    && alias cat="bat --style=plain --paging=never"
have procs  && alias ps="procs"
have dust   && alias du="dust"
have duf    && alias df="duf"
have batman && alias man="batman"
have nvim   && alias vim="nvim"
have helix  && alias hx="helix"
have nnn    && alias n="nnn -d -e"

if have eza; then
    alias ls="eza --long --no-user --icons --sort=name --group-directories-first"
    alias ll="eza --long --all --icons --sort=name --group-directories-first --header --git"
    alias tree="eza --tree --icons"
fi

if have grc; then
    for c in ping dig mount netstat df lsblk; do
        have "$c" && alias "$c"="grc $c"
    done
fi

alias clangs="clang -std=c23 -fsanitize=address,undefined -fno-omit-frame-pointer -Wall -Wextra -Wpedantic \
-Wconversion \
-Wsign-conversion \
-Wshadow \
-Wstrict-prototypes \
-Wswitch-enum \
-Wimplicit-fallthrough \
-Wformat=2 \
-Wundef"
alias clango="clangs -O3 -flto=thin -fno-semantic-interposition"
