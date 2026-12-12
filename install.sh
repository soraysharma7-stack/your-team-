#!/usr/bin/env bash
set -euo pipefail

REPO="${YOUR_TEAM_REPO:-soraysharma7-stack/your-team-}"
BRANCH="${YOUR_TEAM_BRANCH:-main}"
INSTALL_DIR="${YOUR_TEAM_DIR:-$HOME/.local/share/your-team/app}"
BIN_DIR="${YOUR_TEAM_BIN_DIR:-$HOME/.local/bin}"

if [ "$REPO" = "YOUR_GITHUB_USER/YOUR_REPO" ]; then
  echo "Set YOUR_TEAM_REPO or replace YOUR_GITHUB_USER/YOUR_REPO in install.sh before publishing." >&2
  exit 1
fi

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js 24+ is required. Install it from https://nodejs.org/ and re-run." >&2
  exit 1
fi

NODE_MAJOR="$(node -v | sed 's/^v//' | cut -d. -f1)"
if [ "$NODE_MAJOR" -lt 24 ]; then
  echo "Node.js 24+ is required (found $(node -v)). Update Node.js and re-run." >&2
  exit 1
fi

mkdir -p "$(dirname "$INSTALL_DIR")" "$BIN_DIR"

if command -v git >/dev/null 2>&1; then
  if [ -d "$INSTALL_DIR/.git" ]; then
    echo "Updating Your Team in $INSTALL_DIR..."
    git -C "$INSTALL_DIR" pull --ff-only
  else
    rm -rf "$INSTALL_DIR"
    echo "Cloning $REPO ($BRANCH) into $INSTALL_DIR..."
    git clone --depth 1 --branch "$BRANCH" "https://github.com/$REPO.git" "$INSTALL_DIR"
  fi
else
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  echo "Downloading $REPO ($BRANCH)..."
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz" -o "$TMP_DIR/repo.tar.gz"
  tar -xzf "$TMP_DIR/repo.tar.gz" -C "$TMP_DIR"
  EXTRACTED="$(find "$TMP_DIR" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  if [ -z "$EXTRACTED" ]; then
    echo "Downloaded archive was empty." >&2
    exit 1
  fi
  rm -rf "$INSTALL_DIR"
  mv "$EXTRACTED" "$INSTALL_DIR"
fi

if ! command -v pnpm >/dev/null 2>&1; then
  echo "Installing pnpm@10.33.0..."
  npm install -g pnpm@10.33.0
fi

echo "Installing dependencies..."
(
  cd "$INSTALL_DIR"
  pnpm install --frozen-lockfile || pnpm install
)

LAUNCHER="$BIN_DIR/your-team"
cat > "$LAUNCHER" <<EOF
#!/usr/bin/env bash
set -euo pipefail
if [ "\${1:-}" = "cli" ]; then
  shift
  exec pnpm --dir "$INSTALL_DIR" omb "\$@"
else
  exec pnpm --dir "$INSTALL_DIR" electron:dev "\$@"
fi
EOF
chmod +x "$LAUNCHER"

echo ""
echo "Installed Your Team to $INSTALL_DIR"
echo "Run 'your-team' to launch the app (ensure $BIN_DIR is in your PATH)."
