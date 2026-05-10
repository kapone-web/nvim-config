# Neovim Tokyo Retro Config

A Neovim setup with Tokyo Night styling, Telescope, Harpoon, NvimTree, Treesitter, LSP, and `blink.cmp` autocomplete.

## 1. Install core system packages

Ubuntu / Debian:

```bash
sudo apt update
sudo apt install -y git curl unzip tar gzip build-essential ripgrep fd-find python3 python3-pip clang clangd
```

If `fd` is not available as `fd`:

```bash
sudo ln -s $(which fdfind) /usr/local/bin/fd
```

## 2. Install latest Neovim

Ubuntu repositories often contain an old Neovim version. Use the AppImage.

```bash
mkdir -p ~/.local/bin
cd ~/.local/bin

curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
chmod +x nvim-linux-x86_64.appimage
ln -sf ~/.local/bin/nvim-linux-x86_64.appimage ~/.local/bin/nvim

echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Check:

```bash
nvim --version
```

Use Neovim `0.11+` for this config.

## 3. Install Node.js with nvm

Node is needed for Pyright, TypeScript LSP, JSON/CSS LSP, and Tree-sitter CLI.

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
source ~/.bashrc

nvm install --lts
nvm use --lts
```

Check:

```bash
node -v
npm -v
```

Use Node `18+`.

## 4. Install language servers

Do not use `sudo` with npm if you installed Node through `nvm`.

```bash
npm install -g pyright
npm install -g typescript typescript-language-server
npm install -g vscode-langservers-extracted
```

This installs:

- Python: `pyright`
- JavaScript / TypeScript: `typescript-language-server`
- CSS: `vscode-css-language-server`
- JSON: `vscode-json-language-server`

Check:

```bash
which pyright-langserver
which typescript-language-server
which vscode-css-language-server
which vscode-json-language-server
pyright --version
```

If a language server prints `Connection input stream is not set`, that is normal when you run it directly. Neovim starts it with `--stdio`.

## 5. Install Lua language server

Try apt first:

```bash
sudo apt install -y lua-language-server
```

If unavailable, install manually:

```bash
rm -rf ~/.local/share/lua-language-server
rm -f ~/.local/bin/lua-language-server
rm -f /tmp/lua-language-server.tar.gz

mkdir -p ~/.local/bin ~/.local/share/lua-language-server
cd /tmp

curl -L -o lua-language-server.tar.gz \
https://github.com/LuaLS/lua-language-server/releases/download/3.18.2/lua-language-server-3.18.2-linux-x64.tar.gz

tar -xzf lua-language-server.tar.gz -C ~/.local/share/lua-language-server

cat > ~/.local/bin/lua-language-server << 'EOF'
#!/bin/bash
exec "$HOME/.local/share/lua-language-server/bin/lua-language-server" "$@"
EOF

chmod +x ~/.local/bin/lua-language-server
```

Make sure `~/.local/bin` is in PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Check:

```bash
lua-language-server --version
```

## 6. Install Tree-sitter CLI

```bash
npm install -g tree-sitter-cli@0.25.10
```

Check:

```bash
tree-sitter --version
```

Expected:

```text
tree-sitter 0.25.x
```

## 7. Install Nerd Font

This is needed for icons in NvimTree, Telescope, and Dashboard.

```bash
rm -rf ~/.local/share/fonts/JetBrainsMono
mkdir -p ~/.local/share/fonts/JetBrainsMono
cd ~/.local/share/fonts

curl -LO https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz

tar -xf JetBrainsMono.tar.xz -C JetBrainsMono
fc-cache -f -v
```

Select this font in your terminal:

```text
JetBrainsMono Nerd Font
```

If it does not appear, install it system-wide:

```bash
sudo mkdir -p /usr/local/share/fonts/JetBrainsMonoNerd
sudo cp ~/.local/share/fonts/JetBrainsMono/*.ttf /usr/local/share/fonts/JetBrainsMonoNerd/
sudo fc-cache -f -v
```

Then log out and log back in.

## 8. Place the Neovim config

Clone this repository into your Neovim config folder:

```bash
rm -rf ~/.config/nvim
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git ~/.config/nvim
```

Or copy the files manually:

```bash
mkdir -p ~/.config/nvim
cp -r ./* ~/.config/nvim/
```

Your structure should look like this:

```text
~/.config/nvim/
├── init.lua
└── lua/
    ├── config/
    │   ├── options.lua
    │   ├── keybinds.lua
    │   └── lazy.lua
    └── plugins/
        ├── lsp.lua
        ├── treesitter.lua
        ├── telescope.lua
        ├── nvim-tree.lua
        ├── harpoon.lua
        ├── dashboard.lua
        ├── colors.lua
        └── oneliners.lua
```

## 9. Install Neovim plugins

Open Neovim:

```bash
nvim
```

Run:

```vim
:Lazy sync
```

Then restart Neovim.

Install or update Treesitter parsers:

```vim
:TSUpdate
```

## 10. Test LSP and autocomplete

Create a Python test file:

```bash
mkdir -p ~/nvim-test
cd ~/nvim-test
nvim test.py
```

Inside `test.py`, type:

```python
import os

os.
```

You should see Python autocomplete.

Check attached LSP clients:

```vim
:lua print(vim.inspect(vim.lsp.get_clients({ bufnr = 0 })))
```

Expected result includes:

```text
name = "pyright"
```

## Key shortcuts

Leader key:

```text
Space
```

### Telescope

```text
Space ff    Find files
Space fg    Search text in project
Space fr    Recent files
Space fb    Open buffers
Ctrl x      Open Telescope result in horizontal split
Ctrl v      Open Telescope result in vertical split
Ctrl t      Open Telescope result in new tab
```

### Harpoon

```text
Space a     Add current file
Space fl    Open Harpoon list
Space h     Open Harpoon list
Space 1-4   Jump to Harpoon file 1-4
Space n     Next Harpoon file
Space p     Previous Harpoon file
```

### NvimTree

```text
Space e     Toggle file explorer
Space cd    Open native file explorer
```

### LSP

```text
K           Hover documentation
gd          Go to definition
gD          Go to declaration
gi          Go to implementation
gr          Find references
gl          Show diagnostic under cursor
Space rn    Rename symbol
Space ca    Code action
Space f     Format file or selection
```

### Search and replace workflow

```text
Space sf    Search expression and highlight matches
n           Next match
N           Previous match
Space sr    Replace current search in the whole file
```

During replacement:

```text
y           Replace this match
n           Skip this match
a           Replace all
q           Quit replacement
```

### Run code

```vim
:!python3 %
```

Open a terminal inside Neovim:

```vim
:terminal
```

Leave terminal mode:

```text
Ctrl + \ then Ctrl + n
```

## Troubleshooting

### Pyright not working

Check:

```bash
which pyright-langserver
pyright --version
node -v
```

If `pyright-langserver` points to `/usr/local/bin`, remove the old install:

```bash
sudo rm -f /usr/local/bin/pyright
sudo rm -f /usr/local/bin/pyright-langserver
sudo rm -rf /usr/local/lib/node_modules/pyright
```

Reinstall with nvm Node:

```bash
npm install -g pyright
```

### Tree-sitter build error

Use:

```bash
npm install -g tree-sitter-cli@0.25.10
```

Then clean and update:

```bash
rm -rf ~/.local/share/nvim/site/parser
rm -rf ~/.cache/nvim
nvim
```

Inside Neovim:

```vim
:TSUpdate
```

### Font icons show as squares

Check font install:

```bash
fc-list | grep -i JetBrains
fc-match "JetBrainsMono Nerd Font"
```

Then select the font in your terminal preferences.
