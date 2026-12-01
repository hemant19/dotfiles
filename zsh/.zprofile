# Login shell environment.
# Core PATH (including Homebrew, mise shims, ~/.local/bin, and macOS GNU sed/grep/awk)
# is configured in ~/.zshenv so non-login shells and AI agents share it.
# On macOS, /etc/zprofile runs `path_helper` after ~/.zshenv and prepends /usr/bin,
# so we re-apply `_dotfiles_configure_path` here to restore Homebrew & user precedence.

typeset -U path PATH

if (( $+functions[_dotfiles_configure_path] )); then
  _dotfiles_configure_path
fi

if [[ "$OSTYPE" == darwin* && -x /opt/homebrew/bin/brew ]]; then
  export HOMEBREW_PREFIX="/opt/homebrew"
  export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
  export HOMEBREW_REPOSITORY="/opt/homebrew"
  export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
fi

# Machine-specific login overrides live in ~/.zprofile.local (untracked).
if [[ -f "$HOME/.zprofile.local" ]]; then
  source "$HOME/.zprofile.local"
fi
