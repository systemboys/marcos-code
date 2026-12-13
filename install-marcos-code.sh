#!/usr/bin/env bash
set -euo pipefail

erro() { printf '%s\n' "$*" >&2; exit 1; }
(( EUID != 0 )) || erro "Rode este instalador com seu usuário, sem sudo."
(( $# <= 1 )) || erro "Uso: bash install-marcos-code.sh [tag-ou-branch]"
ref=${1:-marcos-code-v0.1.0}
[[ "$ref" =~ ^[a-zA-Z0-9][a-zA-Z0-9./_-]*$ && "$ref" != *..* ]] || erro "Tag ou branch inválida."
for cmd in git curl unzip; do
  command -v "$cmd" >/dev/null || erro "Falta $cmd. No Debian: sudo apt install git curl unzip ca-certificates"
done

origin=https://github.com/systemboys/marcos-code.git
data=${XDG_DATA_HOME:-"$HOME/.local/share"}/marcos-code
config=${XDG_CONFIG_HOME:-"$HOME/.config"}/opencode
repo="$data/source/$ref"
bin="$HOME/.local/bin"
launcher="$bin/marcos-code"
mkdir -p -- "$data/source" "$bin" "$config/themes"

if [[ ! -e "$repo" && ! -L "$repo" ]]; then
  git clone --depth 1 --single-branch --branch "$ref" -- "$origin" "$repo"
else
  [[ ! -L "$repo" && -d "$repo/.git" ]] || erro "Diretório já existe e não parece conter a instalação: $repo"
  [[ "$(git -C "$repo" config --local --get remote.origin.url)" == "$origin" ]] || erro "O remoto existente não é o fork esperado."
  [[ -z "$(git -C "$repo" status --porcelain --untracked-files=no)" ]] || erro "A instalação tem arquivos versionados modificados. Não sobrescrevi nada."
fi

expected=$(git -C "$repo" rev-parse --verify "$ref^{commit}") || erro "A referência $ref não está no clone instalado."
[[ "$(git -C "$repo" rev-parse HEAD)" == "$expected" ]] || erro "O clone existente não está na referência $ref."
theme="$repo/branding/gti-dark.json"
license="$repo/branding/LICENSE-OpenCode.txt"
[[ -f "$theme" && -f "$license" && -f "$repo/bun.lock" ]] || erro "A versão $ref ainda não contém a personalização completa."
required=$(sed -nE 's/.*"packageManager":[[:space:]]*"bun@([0-9]+\.[0-9]+\.[0-9]+)".*/\1/p' "$repo/package.json")
[[ "$required" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || erro "Não consegui ler a versão do Bun exigida pelo projeto."
runtime="$data/bun/$required"
bun="$runtime/bin/bun"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
if [[ ! -x "$bun" ]]; then
  curl --proto '=https' -fsSL https://bun.com/install -o "$tmp/bun-install.sh"
  mkdir -p -- "$tmp/bun-home"
  HOME="$tmp/bun-home" SHELL=/bin/bash BUN_INSTALL="$runtime" bash "$tmp/bun-install.sh" "bun-v$required"
fi
[[ "$("$bun" --version)" == "$required" ]] || erro "A versão do Bun instalado não corresponde à do projeto."
(cd -- "$repo"; export PATH="$runtime/bin:$PATH"; "$bun" install --frozen-lockfile)

{
  printf '#!/usr/bin/env bash\nset -euo pipefail\n# Instalador Marcos Code\n'
  printf 'repo=%q\nbun=%q\n' "$repo" "$bun"
  cat <<'LAUNCH'
projeto="$PWD"
cd -- "$repo"
export PATH="$(dirname -- "$bun"):$PATH"
exec "$bun" run dev "$projeto" "$@"
LAUNCH
} > "$tmp/marcos-code"

if [[ -e "$launcher" || -L "$launcher" ]]; then
  cmp -s -- "$tmp/marcos-code" "$launcher" || erro "Já existe um comando em $launcher. Mantive o original; remova ou renomeie manualmente se quiser substituí-lo."
else
  install -m 755 -- "$tmp/marcos-code" "$launcher"
fi
for nome in gti-dark.json LICENSE-OpenCode.txt; do
  if [[ ! -e "$config/themes/$nome" && ! -L "$config/themes/$nome" ]]; then
    install -m 644 -- "$repo/branding/$nome" "$config/themes/$nome"
  fi
done
if [[ ! -e "$config/cli.json" && ! -L "$config/cli.json" && ! -e "$config/cli.jsonc" && ! -L "$config/cli.jsonc" ]]; then
  printf '%s\n' '{"theme":{"name":"gti-dark","mode":"dark"}}' > "$config/cli.json"
fi

linha='export PATH="$HOME/.local/bin:$PATH"'
if [[ ":$PATH:" != *":$bin:"* ]] && ! grep -Fxq -- "$linha" "$HOME/.bashrc" 2>/dev/null; then
  printf '\n%s\n' "$linha" >> "$HOME/.bashrc"
fi
printf '\nMarcos Code instalado (%s, commit %s).\n' "$ref" "$(git -C "$repo" rev-parse --short=8 HEAD)"
printf '%s\n' 'Abra um novo terminal ou rode: export PATH="$HOME/.local/bin:$PATH"'
printf '%s\n' 'Entre na pasta do projeto e rode marcos-code. Conecte teus provedores com /connect.'
