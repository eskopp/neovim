#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "${tmp}"' EXIT
cp -R "${repo}/nvim/.config/nvim" "${tmp}/nvim"
export XDG_CONFIG_HOME="${tmp}" XDG_DATA_HOME="${tmp}/data" \
  XDG_STATE_HOME="${tmp}/state" XDG_CACHE_HOME="${tmp}/cache"

nvim --headless "+Lazy! restore" +qa

output="$(nvim --headless \
  -c 'lua require("lazy").load({ plugins = vim.tbl_keys(require("lazy.core.config").plugins) })' \
  -c 'lua assert(vim.g.colors_name and vim.g.colors_name:match("^tokyonight"), "colorscheme not loaded")' \
  -c 'qa!' 2>&1)"
echo "${output}"
if grep -qE 'E[0-9]+:|Error|stack traceback' <<<"${output}"; then
  echo "Neovim reported errors on startup" >&2
  exit 1
fi

echo "Startup test passed."
