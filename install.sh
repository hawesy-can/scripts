#!/bin/bash
#
set -x

set -eu -o pipefail

function include_check()
{
  local -n include_var="$1"

  if [ -n "${include_var:-}" ]; then
    echo "$1 is set - multiple inclusion."
    exit 1
  fi

  include_var=1
}

function make_link()
{
  local dest_path="$1"
  local repo_path="$SD/$2"

  # Make the symlink, don't force the issue
  ln -s "$repo_path" "$dest_path" || true
}

function install_from()
{
  local install_from_dir="$1"
  . "$SD/$install_from_dir/install.shinc"
}

SD="$(readlink -f "$(dirname "$0")")"

install_from "coding-agent"
install_from "opencode"
