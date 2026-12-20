# vim:ft=zsh ts=2 sw=2 sts=2
# Fjara, the HQ design system, as a prompt.
# Tokens: https://claude.ai/artifact/KZYYFQjw6NofPCStwNq8jv
#
# Each command is a row: a blank line, the row's text, then the mark, a plain dollar.
# Space does the separating; nothing is boxed.
# Text is ink; context (host, branch, venv, jobs) is muted; meta (how long the
# last command took, the clock) is faint, on the right like a count beside a label.
# Colour only for meaning, and always with a word: eldur for a changed tree and a
# failed command. The mark turns eldur after a failure. Saga voice: say what happened.
# No icons beside text, no emoji, no bold, no dots.
#
# ANSI palette, as Ghostty's Fjara Dark maps it: 0 line, 1 eldur, 7 muted, 8 faint,
# default foreground ink.

zmodload zsh/datetime
autoload -Uz add-zsh-hook

# --- Git: " main", counts against upstream, "changed" when the tree is dirty.
ZSH_THEME_GIT_PROMPT_PREFIX="  %F{7}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%f  %F{1}changed"
ZSH_THEME_GIT_PROMPT_CLEAN=""
ZSH_THEME_GIT_COMMITS_AHEAD_PREFIX="  %F{7}"
ZSH_THEME_GIT_COMMITS_AHEAD_SUFFIX=" ahead%f"
ZSH_THEME_GIT_COMMITS_BEHIND_PREFIX="  %F{7}"
ZSH_THEME_GIT_COMMITS_BEHIND_SUFFIX=" behind%f"

# --- Python venv as a plain muted word; Python's own "(venv)" prefix stays off.
VIRTUAL_ENV_DISABLE_PROMPT=1
ZSH_THEME_VIRTUALENV_PREFIX="  %F{7}"
ZSH_THEME_VIRTUALENV_SUFFIX="%f"

# --- The machine, only over SSH, in muted.
_fjara_host=''
[[ -n $SSH_CONNECTION ]] && _fjara_host="%F{7}${HOST%%.*}%f  "

# --- How long the last command took, once it is worth saying (3 s or more).
_fjara_preexec() { _fjara_t0=$EPOCHREALTIME }
_fjara_precmd() {
  _fjara_took=''
  [[ -z $_fjara_t0 ]] && return
  local -i s=$(( EPOCHREALTIME - _fjara_t0 ))
  unset _fjara_t0
  (( s < 3 )) && return
  if (( s >= 3600 )); then _fjara_took="$(( s / 3600 )) h $(( s % 3600 / 60 )) min"
  elif (( s >= 60 )); then _fjara_took="$(( s / 60 )) min $(( s % 60 )) s"
  else _fjara_took="${s} s"
  fi
  _fjara_took="${_fjara_took}  "
}
add-zsh-hook preexec _fjara_preexec
add-zsh-hook precmd _fjara_precmd

# --- The row.
# Text: host, path, git, venv, jobs; then "exit N" in eldur when the last command failed.
_fjara_row='${_fjara_host}%~$(git_prompt_info)$(git_commits_ahead)$(git_commits_behind)$(virtualenv_prompt_info)%(1j.  %F{7}%j job%(2j.s.)%f.)%(?..  %F{1}exit %?%f)'
# Mark: the plain dollar, in ink; eldur after a failure.
_fjara_mark='%(?.$.%F{1}$%f) '

PROMPT=$'\n'"${_fjara_row}"$'\n'"${_fjara_mark}"

# Meta on the right: duration, then the 24-hour clock, in faint.
RPROMPT='%F{8}${_fjara_took}%T%f'
