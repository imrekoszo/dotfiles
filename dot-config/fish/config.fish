# homebrew, generated with `brew shellenv` from fish
set --global --export HOMEBREW_PREFIX "/opt/homebrew";
set --global --export HOMEBREW_CELLAR "/opt/homebrew/Cellar";
set --global --export HOMEBREW_REPOSITORY "/opt/homebrew";
fish_add_path --global --move --path "/opt/homebrew/bin" "/opt/homebrew/sbin";
if test -n "$MANPATH"; set --global --export MANPATH (string replace --regex '^:*(.*?):*$' ':$1' -- "$MANPATH"); end;
if not set --query INFOPATH; set INFOPATH ''; end; set --global --export INFOPATH "/opt/homebrew/share/info" $INFOPATH;

# additional paths
fish_add_path --global --move --path ~/.local/bin

# Load optional machine-specific paths
set -l xdg_config_home ~/.config
if set -q XDG_CONFIG_HOME; and test -n "$XDG_CONFIG_HOME"
    set xdg_config_home $XDG_CONFIG_HOME
end
set -l local_paths_fish "$xdg_config_home/dotfiles/config/local-dotfiles/fish/local-paths.fish"
if test -f "$local_paths_fish"
    source "$local_paths_fish"
end

# whatever this means
set -gx LC_ALL en_US.UTF-8

##########################################
# Interactive mode configurations follow #
##########################################
status is-interactive || exit

##
## Look and feel
##

# suppress the default login message
set -gx fish_greeting

##
## prompt
##
# starship - works with ghostty
starship init fish | source

##
## Tools
##

# fzf.fish
set fzf_diff_highlighter delta --paging=never --width=20
set fzf_fd_opts --hidden

# bb-fzf
bind ctrl-alt-b bbf

# pagers
set -gx BAT_THEME OneHalfLight
set -gx LESS -iR

# Z config
zoxide init --cmd j fish | source

# eza
set -gx EZA_STANDARD_OPTIONS --group --header --group-directories-first --classify

# editors
if type -q micro
    set -gx EDITOR micro
    abbr -a e micro
end
set -l visual_editor
if type -q subl
    set visual_editor subl
end
if type -q zed
    set visual_editor zed
end
if set -q visual_editor[1]
    set -gx VISUAL "$visual_editor --wait"
    abbr -a e $visual_editor
    # prefer IntelliJ IDEA for files in its open projects
    if type -q visual; and type -q idea
        set -gx VISUAL_FALLBACK $visual_editor
        set -gx VISUAL 'visual --wait'
        abbr -a e visual
    end
end


##
## Abbreviations
##
abbr a 'abbr | grep -i'

# brew
abbr buu 'brew update && brew upgrade'

# git
## functions: ggone, gprune
abbr glol git lg
abbr tiga tig --all
abbr grbom 'git rebase origin/(__git.default_branch)'
abbr grbum 'git rebase upstream/(__git.default_branch)'
abbr gmum 'git merge upstream/(__git.default_branch)'
## custom gitconfig: short-peek
abbr gs git short-peek
abbr gmu 'gmu_ && git short-peek'
abbr gmp 'gmu_ && gprune ; git short-peek'
abbr gmpa 'gmu_ --autostash && gprune ; git short-peek'
abbr gsb git status -sb
abbr gsta git stash push
abbr gclu git clone -o upstream
abbr gswd git switch --detach


# grep
abbr ig grep -i

# Intellij
abbr imp idea-merge-patcher
abbr gmt 'idea-merge-patcher >/dev/null 2>&1; git mergetool --no-prompt'

# clojure + custom certs for dep resolution under osx
# seems to be causing ssl errors when pulling deps from public repos
set -gx CLJ_JVM_OPTS -Djavax.net.ssl.trustStoreType=KeychainStore
set -gx JAVA_TOOL_OPTIONS -Djavax.net.ssl.trustStoreType=KeychainStore
set -gx BABASHKA_PRELOADS '(System/setProperty "javax.net.ssl.trustStore" (str (System/getenv "JAVA_HOME") "/lib/security/cacerts"))'
# try - https://github.com/tobi/try
#
# mid-2026 there was a problem with this due to some ruby version mismatch,
# if it ever comes out again, check the commit history on how it was solved
#
functions -q try; and functions -e try
eval (try init ~/dev/sandbox/tries | string collect)

if set -q REX_BLOCK; and type -q rex
    rex completion fish | source
end
