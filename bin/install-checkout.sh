#!/bin/sh
# shellcheck shell=sh
# Wrapped in main so a piped `curl ... | zsh` reads the whole script before any command can consume stdin.

main() {
  ref=${CHECKOUT_REF:-main}
  url="https://raw.githubusercontent.com/Roho7/skills/$ref/bin/checkout"
  bin_dir="$HOME/.local/bin"
  target="$bin_dir/checkout"
  rc="$HOME/.zshrc"

  mkdir -p "$bin_dir" || return 1
  if ! curl -fsSL "$url" -o "$target.tmp" </dev/null; then
    rm -f "$target.tmp"
    echo "install-checkout: failed to download $url" >&2
    return 1
  fi
  chmod +x "$target.tmp" && mv "$target.tmp" "$target" || return 1
  echo "install-checkout: installed $target from $ref"

  if [ -f "$rc" ] && grep -E '^[^#]*PATH=.*\.local/bin' "$rc" >/dev/null 2>&1; then
    echo "install-checkout: ~/.local/bin is already on PATH in $rc"
  else
    # shellcheck disable=SC2016
    printf '\nexport PATH="$HOME/.local/bin:$PATH"\n' >>"$rc"
    echo "install-checkout: added ~/.local/bin to PATH in $rc; open a new shell"
  fi

  if ! command -v gh >/dev/null 2>&1; then
    echo "install-checkout: warning: gh is not installed (brew install gh)" >&2
  elif ! gh auth status </dev/null >/dev/null 2>&1; then
    echo "install-checkout: warning: gh is not logged in (gh auth login)" >&2
  fi

  if [ -f "$rc" ] && grep -E '^[[:space:]]*(function[[:space:]]+checkout|checkout[[:space:]]*\(\))' "$rc" >/dev/null 2>&1; then
    echo "install-checkout: warning: $rc defines a checkout shell function, which shadows the script; remove it to use the script" >&2
  fi

  cat <<'EOF'
install-checkout: optional, add to ~/.zshrc:
  export CHECKOUT_CODE_DIR="$HOME/code"                 # where checkout looks for clones outside a repo
  export CHECKOUT_REPOS="op=owner/repo gp=owner/other"  # alias=owner/repo pairs
EOF
}

main "$@"
