#!/usr/bin/env sh
set -eu

ajin_repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ajin_codex_root="${CODEX_HOME:-${HOME}/.codex}"
ajin_pet_dir="${ajin_codex_root}/pets/ajin"

mkdir -p "${ajin_pet_dir}"
cp "${ajin_repo_dir}/pet.json" "${ajin_pet_dir}/pet.json"
cp "${ajin_repo_dir}/spritesheet.webp" "${ajin_pet_dir}/spritesheet.webp"

printf 'Ajin installed to %s\n' "${ajin_pet_dir}"
printf '%s\n' 'Restart Codex if the pet list does not refresh immediately.'
