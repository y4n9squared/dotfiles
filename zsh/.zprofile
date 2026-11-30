[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# For login shells, zsh sources ~/.zshenv before ~/.zprofile. On macOS,
# /etc/zprofile then runs path_helper, which moves /etc/paths and
# /etc/paths.d entries ahead of everything, and brew shellenv above
# prepends /opt/homebrew/bin. Re-source .zshenv last so our own prepends
# stay in front.
[[ ${OSTYPE} == darwin* ]] && source ~/.zshenv
