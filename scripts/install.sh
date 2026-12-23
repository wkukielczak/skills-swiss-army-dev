#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Install, update, or remove a package from this repository.

Usage:
  bash install.sh --package NAME [--target CLIENT] [--project PATH] [--global] [--uninstall]

Options:
  --package NAME     swiss-army-dev, swift-planning, or domain-driven-dev
  --target CLIENT    A skills CLI agent ID (e.g. codex, claude-code, opencode).
                     Required for swiss-army-dev and swift-planning; defaults to opencode for domain-driven-dev.
  --project PATH     Target project directory (default: current directory)
  --global, -g       Use the current user's global directories
  --uninstall        Remove the selected package
  -h, --help         Show this help
EOF
}

package=''
target=''
project_path="$PWD"
global_scope=0
uninstall=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --package|--target|--project)
      if [[ $# -lt 2 || -z "$2" || "$2" == -* ]]; then
        echo "Missing value for $1" >&2
        exit 2
      fi
      case "$1" in
        --package) package="$2" ;;
        --target) target="$2" ;;
        --project) project_path="$2" ;;
      esac
      shift 2
      ;;
    --global|-g) global_scope=1; shift ;;
    --uninstall) uninstall=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

script_dir="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

case "$package" in
  domain-driven-dev)
    if [[ -n "$target" && "$target" != opencode ]]; then
      echo "The full domain-driven-dev package requires the opencode target." >&2
      exit 2
    fi
    options=(--project "$project_path")
    if [[ "$global_scope" -eq 1 ]]; then options+=(--global); fi
    if [[ "$uninstall" -eq 1 ]]; then options+=(--uninstall); fi
    exec bash "$script_dir/install-domain-driven-dev.sh" "${options[@]}"
    ;;
  swiss-army-dev|swift-planning)
    if [[ ! "$target" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
      echo "Pass a single skills CLI agent ID with --target (e.g. codex)." >&2
      exit 2
    fi
    ;;
  *)
    echo "Select --package swiss-army-dev, swift-planning, or domain-driven-dev." >&2
    exit 2
    ;;
esac

if ! command -v npx >/dev/null 2>&1; then
  echo "$package installation and removal require npx (Node.js and npm)." >&2
  exit 1
fi

repo_root="$(cd -- "$script_dir/.." && pwd)"
options=(--agent "$target" --yes --no-config)
if [[ "$global_scope" -eq 1 ]]; then
  options+=(--global)
else
  if [[ ! -d "$project_path" ]]; then
    echo "Project path does not exist: $project_path" >&2
    exit 1
  fi
  CDPATH= cd -- "$project_path"
fi

if [[ "$uninstall" -eq 1 ]]; then
  exec npx --yes skills remove "$package" "${options[@]}"
fi
exec npx --yes skills add "$repo_root" --skill "$package" --copy --no-gitignore "${options[@]}"
