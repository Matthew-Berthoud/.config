# fnm itself is installed via the Brewfile
eval "$(fnm env --shell zsh)"

# Desired Node version
NODE_VERSION=24

fnm install "$NODE_VERSION" # no-op if already installed
fnm default "$NODE_VERSION"

# Install global packages in the global node version
fnm use "$NODE_VERSION"

# List of global packages to ensure are present
packages=(
  "@fsouza/prettierd"
  "@google/gemini-cli"
  "@tailwindcss/language-server@latest"
  "bash-language-server"
  "graphql-language-service-cli"
  "npm@latest"
  "oxfmt"
  "oxlint"
  "prettier"
  "pyright"
  "vscode-langservers-extracted"
)

for pkg in $packages; do
  # Strip only a trailing version tag. "${pkg%%@*}" would expand to the empty
  # string for scoped names like @fsouza/prettierd, so `npm list -g ""` always
  # succeeded and those packages were silently never installed.
  name="${pkg%@*}"
  [ -z "$name" ] && name="$pkg"
  if ! npm list -g --depth=0 "$name" &>/dev/null; then
    echo "Installing global npm package: $pkg"
    npm i -g "$pkg"
  fi
done
