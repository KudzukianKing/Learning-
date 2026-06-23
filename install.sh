#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/kudzukianking/learning-.git"
PROJECT_DIR="Learning-"
MIN_NODE_VERSION=18

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
RESET='\033[0m'

info()  { printf "${BLUE}▸${RESET} %s\n" "$*"; }
ok()    { printf "${GREEN}✓${RESET} %s\n" "$*"; }
warn()  { printf "${YELLOW}⚠${RESET} %s\n" "$*"; }
fail()  { printf "${RED}✗${RESET} %s\n" "$*" >&2; exit 1; }

printf "\n${BOLD}Learning- Project Installer${RESET}\n"
printf "Remotion video project setup\n\n"

# --- Check Node.js ---
if ! command -v node &>/dev/null; then
  fail "Node.js is not installed. Install Node.js $MIN_NODE_VERSION+ from https://nodejs.org"
fi

NODE_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
if [ "$NODE_VERSION" -lt "$MIN_NODE_VERSION" ]; then
  fail "Node.js v${MIN_NODE_VERSION}+ required (found v$(node -v | sed 's/v//')). Update at https://nodejs.org"
fi
ok "Node.js $(node -v)"

# --- Check npm ---
if ! command -v npm &>/dev/null; then
  fail "npm is not installed. It should come with Node.js — reinstall from https://nodejs.org"
fi
ok "npm $(npm -v)"

# --- Check git ---
if ! command -v git &>/dev/null; then
  fail "git is not installed. Install it from https://git-scm.com"
fi
ok "git $(git --version | awk '{print $3}')"

# --- Clone or detect existing repo ---
if [ -f "package.json" ] && grep -q '"learning-video"' package.json 2>/dev/null; then
  info "Already inside the project directory"
  PROJECT_DIR="."
elif [ -d "$PROJECT_DIR" ]; then
  warn "$PROJECT_DIR/ already exists — using existing directory"
else
  info "Cloning repository..."
  git clone "$REPO_URL" "$PROJECT_DIR"
  ok "Cloned into $PROJECT_DIR/"
fi

cd "$PROJECT_DIR"

# --- Install dependencies ---
info "Installing dependencies..."
npm install
ok "Dependencies installed"

# --- Done ---
printf "\n${GREEN}${BOLD}Setup complete!${RESET}\n\n"
printf "Get started:\n"
if [ "$PROJECT_DIR" != "." ]; then
  printf "  ${BOLD}cd %s${RESET}\n" "$PROJECT_DIR"
fi
printf "  ${BOLD}npm run dev${RESET}        Start Remotion Studio\n"
printf "  ${BOLD}npx remotion render${RESET} Render a video\n"
printf "  ${BOLD}npm run lint${RESET}       Lint the project\n\n"
