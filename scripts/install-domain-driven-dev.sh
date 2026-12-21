#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Install or uninstall the Domain-Driven Dev agent and skill for OpenCode.

Usage:
  install-domain-driven-dev.sh [--project PATH] [--global] [--uninstall]

Options:
  --project PATH   Target project directory (default: current directory)
  --global, -g     Install for the current user in ~/.config/opencode
  --uninstall      Remove the managed agent and skill folders
  -h, --help       Show this help
EOF
}

project_path="$PWD"
global_scope=0
uninstall=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project)
      if [[ $# -lt 2 ]]; then
        echo "Missing value for --project" >&2
        exit 2
      fi
      project_path="$2"
      shift 2
      ;;
    --global|-g)
      global_scope=1
      shift
      ;;
    --uninstall)
      uninstall=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
source_agents="$repo_root/agents/domain-driven-dev"
source_skill="$repo_root/skills/domain-driven-dev"

if [[ "$global_scope" -eq 1 ]]; then
  opencode_root="$HOME/.config/opencode"
  scope_label="user (global)"
else
  if [[ ! -d "$project_path" ]]; then
    echo "Project path does not exist: $project_path" >&2
    exit 1
  fi
  project_path="$(cd "$project_path" && pwd)"
  opencode_root="$project_path/.opencode"
  scope_label="project: $project_path"
fi

target_agents="$opencode_root/agents/domain-driven-dev"
target_skill="$opencode_root/skills/domain-driven-dev"

if [[ "$uninstall" -eq 1 ]]; then
  for target in "$target_agents" "$target_skill"; do
    if [[ -e "$target" ]]; then
      rm -rf "$target"
      echo "Removed $target"
    fi
  done
  echo "Uninstalled domain-driven-dev from $scope_label."
  exit 0
fi

if [[ ! -d "$source_agents" ]]; then
  echo "Agent source directory is missing: $source_agents" >&2
  exit 1
fi
if [[ ! -d "$source_skill" ]]; then
  echo "Skill source directory is missing: $source_skill" >&2
  exit 1
fi

# Replace only the folders managed by this installer so updates do not leave
# stale files behind. Custom files belong outside these folders.
rm -rf "$target_agents" "$target_skill"
mkdir -p "$target_agents" "$target_skill"
cp -R "$source_agents/." "$target_agents/"
cp -R "$source_skill/." "$target_skill/"

echo "Installed domain-driven-dev ($scope_label)."
echo "  Agents: $target_agents"
echo "  Skill:  $target_skill"
echo "OpenCode reloads configuration automatically. Select the 'domain-driven-dev' agent in a new session."
