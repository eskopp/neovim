#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf -- "${tmp}"' EXIT
export HOME="${tmp}/home"
source_dir="${repo}/nvim/.config/nvim"

installed() {
  [[ "$(readlink -f "${HOME}/.config/nvim")" == "${source_dir}" ]]
}

mkdir -p "${HOME}/.config/nvim"
echo mine > "${HOME}/.config/nvim/init.lua"
bash "${repo}/install.sh"
installed
[[ "$(cat "${HOME}"/.dotfiles-backup/*/nvim/init.lua)" == mine ]]

bash "${repo}/install.sh"
installed

rm "${HOME}/.config/nvim"
ln -s "${source_dir}" "${HOME}/.config/nvim"
bash "${repo}/install.sh"
installed

mv "${HOME}/.config" "${tmp}/linked"
ln -s "${tmp}/linked" "${HOME}/.config"
if bash "${repo}/install.sh"; then
  echo "Expected symlinked ~/.config to be refused" >&2
  exit 1
fi

echo "Install tests passed."
