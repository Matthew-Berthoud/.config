bindkey -v
bindkey "^?" backward-delete-char
bindkey "^H" backward-delete-char
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd 'v' edit-command-line

setopt IGNORE_EOF
setopt PROMPT_SUBST

alias cssbattle="pbpaste | python $SCRIPTS/cssbattle_condenser.py | pbcopy"
alias daily="$WORKFLOW/open_daily_note.sh"
alias dockernuke="docker system prune --all --volumes --force"
alias dotsync="zsh $SCRIPTS/sync.sh"
alias ai="clear && claude"
alias beer="zsh $SCRIPTS/beer.sh"
alias im="nvim"
alias la="ls -lahG"
alias love="/Applications/love.app/Contents/MacOS/love"
alias ls="ls -G"
alias mc="$SCRIPTS/toggle_minecraft_keybinds.sh"
alias so="source $CONFIG/zsh/.zshenv && source $CONFIG/zsh/.zprofile && source $CONFIG/zsh/.zshrc"
alias treedme='tree -a --gitignore --dirsfirst -I ".git/" --noreport | pbcopy'
alias v="nvim"
alias vi="nvim"
alias vim="nvim"
alias vrg='nvim $(git diff --name-only HEAD; git ls-files --others --exclude-standard)'
alias wtf="npm -v && node -v && which npm && which node"
alias ald="cd $WORK_REPOS/ATOMS/atoms-local-dev/lithium && docker desktop start && make down-v && git pull && make pull && make up && cd -"
alias dif='open "https://gitlab.govcloud.blackcape.dev/atoms/development/applications/atoms-ui/-/compare/main...$(git branch --show-current)"'

# --no-rehash: shims are rebuilt on install; run `pyenv rehash` if one is missing
eval "$(pyenv init - --no-rehash zsh)"

source "$SCRIPTS/git-prompt.sh"
PROMPT='
%F{8}╭─%f %F{cyan}%*%f %F{blue}%1~%f$(__git_ps1)
%F{8}╰─%f %# '

source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Ruby version manager (--no-rehash: shims are rebuilt on install; run `rbenv rehash` if one is missing)
eval "$(rbenv init - --no-rehash zsh)"

# Node version manager: reads .nvmrc / .node-version and switches on cd
eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"
# Override fnm's cd hook to auto-install missing versions (like the old nvm hook),
# and run it once now since new shells/tmux panes often start inside a project.
_fnm_autoload_hook() { fnm use --silent-if-unchanged --install-if-missing; }
_fnm_autoload_hook

# Docker auto-completions
FPATH="$HOME/.docker/completions:$FPATH"
autoload -Uz compinit
compinit

# claude
export PATH="$HOME/.local/bin:$PATH"

# avoid github api rate-limiting for bob (neovim version manager)
bob() { GITHUB_TOKEN=$(gh auth token) command bob "$@"; }

# increase max open file descriptors from 256 so that neovim doesn't complain
ulimit -n 8192

# THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
