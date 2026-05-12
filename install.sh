#!/usr/bin/env bash
set -euo pipefail

trim() {
  local var="$*"
  var="${var#"${var%%[![:space:]]*}"}"
  var="${var%"${var##*[![:space:]]}"}"
  printf '%s' "$var"
}

echo "Installing pi and CLI tools..."
npm install -g @earendil-works/pi-coding-agent
npm install -g firecrawl-cli

agent_dir="$HOME/.pi/agent"
extensions_dir="$agent_dir/extensions"
mkdir -p "$extensions_dir"

echo "Installing pi settings..."
cp ./pi-settings.json "$agent_dir/settings.json"

if [ -d ./extensions ]; then
  echo "Installing local extensions..."
  cp -R ./extensions/. "$extensions_dir/"
fi

if [ -f ./packages.txt ]; then
  echo "Installing pi packages..."
  while IFS= read -r raw_line || [ -n "$raw_line" ]; do
    line="$(trim "$raw_line")"
    [ -z "$line" ] && continue
    case "$line" in \#*) continue ;; esac
    pi install $line
  done < ./packages.txt
fi

if [ -f ./skills.txt ]; then
  echo "Installing skills..."
  while IFS= read -r raw_line || [ -n "$raw_line" ]; do
    line="$(trim "$raw_line")"
    [ -z "$line" ] && continue
    case "$line" in \#*) continue ;; esac
    npx skills add $line -g --agent pi -y
  done < ./skills.txt
fi

echo ""
echo "Done. Start pi with: pi"
echo "Then authenticate inside pi with: /login"
