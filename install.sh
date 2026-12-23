#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
CONFIG_DIR="${HOME}/.config"
TARGET="${CONFIG_DIR}/nvim"

die() {
  echo "Error: $*" >&2
  exit 1
}

command -v stow >/dev/null 2>&1 || die "GNU Stow is not installed: sudo pacman -S stow"
[[ ! -L "${CONFIG_DIR}" ]] || die "Refusing to work through a symlinked folder: ${CONFIG_DIR}"

if [[ -L "${TARGET}" && "$(readlink -f "${TARGET}")" == "${REPO_DIR}/nvim/.config/nvim" ]]; then
  # GNU Stow does not recognize absolute symlinks as its own.
  if [[ "$(readlink "${TARGET}")" == /* ]]; then
    rm -- "${TARGET}"
  fi
elif [[ -e "${TARGET}" || -L "${TARGET}" ]]; then
  mkdir -p "${HOME}/.dotfiles-backup"
  backup="$(mktemp -d "${HOME}/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)-XXXXXX")"
  mv -- "${TARGET}" "${backup}/nvim"
  echo "Backed up ${TARGET} to ${backup}/nvim"
fi

mkdir -p "${CONFIG_DIR}"
stow --dir "${REPO_DIR}" --target "${HOME}" nvim

echo "Done: ${TARGET} -> ${REPO_DIR}/nvim/.config/nvim"
