
#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# claude-code locale fix: macOS hands SSH/Terminal sessions LC_CTYPE=UTF-8 with
# no LANG. That is not a valid POSIX locale name — asking for it yields
# LANG="" / LC_COLLATE=C, so locale-aware width handling falls back to C and
# wide/multibyte glyphs render as tofu.
export LANG=${LANG:-en_US.UTF-8}
export LC_CTYPE=en_US.UTF-8

# Omarchy-style prompt, translated from the bash PS1 on archwork. Bright-green
# Nerd Font glyph (U+EA9F), bright-white basename of cwd, bright-cyan git branch
# in parens, literal "$". vcs_info replaces bash's __git_ps1.
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' (%b)'
zstyle ':vcs_info:git:*' actionformats ' (%b|%a)'
precmd_vcs_info() { vcs_info }
precmd_functions+=(precmd_vcs_info)
setopt PROMPT_SUBST
PROMPT='%B%F{10}%f%b %F{15}%1~%f%B%F{14}${vcs_info_msg_0_}%f%b $ '
