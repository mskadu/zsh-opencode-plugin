if (( ! $+commands[opencode] )); then
  return
fi

# -------------------------------------------------------------------
# Version detection — v2 uses "--completions", v1 uses "completion"
# -------------------------------------------------------------------

if opencode --completions zsh &>/dev/null; then
  typeset -g _OPENCODE_V2=1
else
  typeset -g _OPENCODE_V2=0
fi

# -------------------------------------------------------------------
# Aliases — core TUI
# -------------------------------------------------------------------

alias oc='opencode'
alias occ='opencode --continue'
if (( _OPENCODE_V2 )); then
  alias ocfc='opencode run --fork --continue'  # v2: --fork is only on "run"
  alias ocmin='opencode mini'
  alias ocminc='opencode mini --continue'
else
  alias ocfc='opencode --fork --continue'
fi
if (( _OPENCODE_V2 )); then
  alias ocm='opencode run --model'  # v2: --model is only on "run"
else
  alias ocm='opencode --model'
fi
alias ocp='opencode --prompt'
if (( ! _OPENCODE_V2 )); then
  alias ocpu='opencode --pure'  # v1 only
fi

# -------------------------------------------------------------------
# Aliases — run (non-interactive)
# -------------------------------------------------------------------

alias ocr='opencode run'
alias ocrc='opencode run --continue'
if (( ! _OPENCODE_V2 )); then
  alias ocrs='opencode run --share'  # v1 only
fi
alias ocrj='opencode run --format json'
alias ocrf='opencode run --file'
if (( ! _OPENCODE_V2 )); then
  alias ocra='opencode run --attach'  # v1 only
fi
alias ocrq='opencode run --dangerously-skip-permissions'

# -------------------------------------------------------------------
# Aliases — server
# -------------------------------------------------------------------

alias ocs='opencode serve'
if (( _OPENCODE_V2 )); then
  alias ocss='opencode service start'
  alias ocshr='opencode service stop'
  alias ocsr='opencode service restart'
  alias ocstt='opencode service status'
  alias ocpair='opencode pair'
  alias ocpairr='opencode pair --remote'
else
  alias ocw='opencode web'  # v1 only
  alias oca='opencode attach'  # v1 only
fi
alias ocacp='opencode acp'

# -------------------------------------------------------------------
# Aliases — auth
# -------------------------------------------------------------------

alias ocau='opencode auth'
alias oclogin='opencode auth login'
alias ocaul='opencode auth list'
alias oclogout='opencode auth logout'

# -------------------------------------------------------------------
# Aliases — models
# -------------------------------------------------------------------

alias ocmo='opencode models'
if (( ! _OPENCODE_V2 )); then
  alias ocmor='opencode models --refresh'  # v1 only
  alias ocmov='opencode models --verbose'  # v1 only
fi

# -------------------------------------------------------------------
# Aliases — MCP
# -------------------------------------------------------------------

alias ocmc='opencode mcp'
alias ocmca='opencode mcp add'
alias ocmcl='opencode mcp list'
alias ocmcau='opencode mcp auth'
alias ocmclo='opencode mcp logout'
if (( ! _OPENCODE_V2 )); then
  alias ocmcd='opencode mcp debug'  # v1 only
fi

# -------------------------------------------------------------------
# Aliases — agents
# -------------------------------------------------------------------

if (( _OPENCODE_V2 )); then
  # v2: only "debug agents" exists (list only, no create/list subcommands)
  alias ocag='opencode debug agents'
else
  alias ocag='opencode agent'
  alias ocagl='opencode agent list'
  alias ocagc='opencode agent create'
fi

# -------------------------------------------------------------------
# Aliases — sessions
# -------------------------------------------------------------------

alias ocse='opencode session'
alias ocsel='opencode session list'
alias ocsed='opencode session delete'

# -------------------------------------------------------------------
# Aliases — stats
# -------------------------------------------------------------------

alias ocst='opencode stats'
alias ocstm='opencode stats --models'

# -------------------------------------------------------------------
# Aliases — export / import
# -------------------------------------------------------------------

if (( _OPENCODE_V2 )); then
  alias ocex='opencode session export'  # v2: moved under session
  alias ocim='opencode session import'  # v2: moved under session
else
  alias ocex='opencode export'
  alias ocim='opencode import'
fi

# -------------------------------------------------------------------
# Aliases — GitHub
# -------------------------------------------------------------------

if (( ! _OPENCODE_V2 )); then
  alias ocgh='opencode github'  # v1 only
  alias ocghi='opencode github install'  # v1 only
  alias ocghr='opencode github run'  # v1 only
  alias ocpr='opencode pr'  # v1 only
fi

# -------------------------------------------------------------------
# Aliases — plugins
# -------------------------------------------------------------------

alias ocpl='opencode plugin'
if (( ! _OPENCODE_V2 )); then
  alias ocplug='opencode plug'  # v1 only
  alias ocplg='opencode plugin --global'  # v1 only
fi

# -------------------------------------------------------------------
# Aliases — debug / database
# -------------------------------------------------------------------

alias ocdbg='opencode debug'
if (( _OPENCODE_V2 )); then
  alias ocdbp='opencode debug paths'  # v2: db path -> debug paths
else
  alias ocdb='opencode db'  # v1 only
  alias ocdbp='opencode db path'
  alias ocdbm='opencode db migrate'  # v1 only — no migrate in v2
fi

# -------------------------------------------------------------------
# Aliases — maintenance
# -------------------------------------------------------------------

alias ocup='opencode upgrade'
alias ocun='opencode uninstall'
alias occom='opencode completion'

# -------------------------------------------------------------------
# Completion wiring
# -------------------------------------------------------------------

: ${ZSH_CACHE_DIR:="$HOME/.cache/zsh"}

if [[ ! -f "$ZSH_CACHE_DIR/completions/_opencode" ]]; then
  typeset -g -A _comps
  autoload -Uz _opencode
  _comps[opencode]=_opencode
fi

# Generate completions; opencode v2 uses "--completions", v1 uses "completion".
if opencode --completions zsh &>/dev/null; then
  command opencode --completions zsh >! "$ZSH_CACHE_DIR/completions/_opencode" &|
elif opencode completion zsh &>/dev/null; then
  command opencode completion zsh >! "$ZSH_CACHE_DIR/completions/_opencode" &|
fi
