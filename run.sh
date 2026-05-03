#!/bin/sh
set -eu

# run.sh - Centralized Terraform entrypoint
# Usage: ./run.sh <command> [extra terraform args]
#   Commands: init, plan, apply, destroy, validate, fmt, output, show, graph
#   ENV=staging ./run.sh plan   (defaults to "dev")

ENV="${ENV:-dev}"
ENV_DIR="${ENV}"

# Verify environment directory exists
if [ ! -d "${ENV_DIR}" ]; then
  echo "Error: Environment directory '${ENV_DIR}' not found." >&2
  exit 1
fi

# Map terraform commands that need auto-approve
CMD="$1"
shift || true

AUTO_APPROVE=""
if [ "${CMD}" = "apply" ] || [ "${CMD}" = "destroy" ]; then
  # Confirm destructive actions
  echo "Running 'terraform ${CMD}' in environment '${ENV}'"
  printf "Are you sure? [y/N] "
  read -r CONFIRM
  if [ "${CONFIRM}" != "y" ] && [ "${CONFIRM}" != "Y" ]; then
    echo "Cancelled."
    exit 0
  fi
  AUTO_APPROVE="-auto-approve"
fi

# Build Docker run command
# Mount the whole repo so modules/ can be resolved via relative path from env dir
# Only use -t if running in a terminal
TTY_FLAG=""
if [ -t 0 ]; then
  TTY_FLAG="-it"
fi

docker run --rm ${TTY_FLAG} \
  -v "${PWD}:/workspace" \
  -w "/workspace/${ENV_DIR}" \
  -e AWS_ACCESS_KEY_ID="${AWS_ACCESS_KEY_ID:-}" \
  -e AWS_SECRET_ACCESS_KEY="${AWS_SECRET_ACCESS_KEY:-}" \
  -e AWS_SESSION_TOKEN="${AWS_SESSION_TOKEN:-}" \
  -e AWS_PROFILE="${AWS_PROFILE:-}" \
  -e AWS_DEFAULT_REGION="${AWS_DEFAULT_REGION:-}" \
  hashicorp/terraform:1.11 \
  "${CMD}" ${AUTO_APPROVE} "$@"
