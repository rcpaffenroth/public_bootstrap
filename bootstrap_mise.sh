#! /bin/bash

if ! command -v mise >/dev/null 2>&1; then
    echo "mise not found, installing..."
    curl https://mise.run | sh
else
    echo "mise is already installed."
fi

echo
echo "Hints:"
echo "  - Add mise to your shell startup, e.g. in ~/.bashrc:"
echo "      eval \"\$(~/.local/bin/mise activate bash)\""
echo "  - Or for fish"
echo "      ~/.local/bin/mise activate fish | source"
echo "  - Reload your shell or run: source ~/.bashrc"
echo "  - Then run 'mise install' in a project directory with a mise config to install its tools."
