#!/bin/env zsh

BASE_PATH="$HOME/.local/share/zinit/completions/__nav__"

if [[ "$OSTYPE" == "darwin"* ]]; then
    FZF_KEY_BINDINGS="$(brew --prefix)/opt/fzf/shell/key-bindings.zsh"
    FZF_COMPLETION="$(brew --prefix)/opt/fzf/shell/completion.zsh"
else
    FZF_KEY_BINDINGS="/usr/share/fzf/key-bindings.zsh"
    FZF_COMPLETION="/usr/share/fzf/completion.zsh"
fi

if type "zoxide" > /dev/null; then eval "$(zoxide init zsh --no-cmd)"; fi

declare -A MY_COMMANDS
MY_COMMANDS=(
  ["pyenv"]="pyenv init -"
  ["pyenv-virtualenv"]="pyenv virtualenv-init -"
  ["git-lfs"]="git lfs completion zsh"
  ["bun"]="bun completions"
  ["task"]="task --completion zsh"
  ["tenv"]="tenv completion zsh"
)

for command completion_command in "${(@kv)MY_COMMANDS}"; do
  if type "$command" > /dev/null && [ ! -f "${BASE_PATH}_${command}" ]; then
    eval "${completion_command}" > "${BASE_PATH}_${command}"
  fi
done

[ -s "$FZF_KEY_BINDINGS" ] && source "$FZF_KEY_BINDINGS"

if [ -s "$FZF_COMPLETION" ]; then
    source "$FZF_COMPLETION"

    if [ -s "$HOME/.dotfiles/tools/fzf-git/fzf-git.sh" ]; then
        source "$HOME/.dotfiles/tools/fzf-git/fzf-git.sh"

        _fzf_git_fzf() {
          fzf --height 90% --tmux 90%,70% \
            --layout reverse --multi --min-height 20+ --border \
            --no-separator --header-border horizontal \
            --border-label-pos 2 \
            --color 'label:blue' \
            --preview-window 'right,50%' --preview-border line \
            --bind 'ctrl-/:change-preview-window(down,50%|hidden|)' "$@"
        }
    fi
fi

# Load after fzf
if type "atuin" > /dev/null; then eval "$(atuin init zsh --disable-up-arrow)"; fi
