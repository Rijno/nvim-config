# nvim-config

My Neovim setup, based on [LazyVim](https://www.lazyvim.org/).

**Cheat sheet:** [cheatsheet.pdf](cheatsheet.pdf) (A4 landscape, 3 pages; print double-sided, flip on short edge)

## Install on Windows

Run everything in PowerShell.

1. Install the tools:

   ```powershell
   winget install -e --id Git.Git
   winget install -e --id Neovim.Neovim
   winget install -e --id BurntSushi.ripgrep.MSVC
   winget install -e --id sharkdp.fd
   winget install -e --id junegunn.fzf
   winget install -e --id JesseDuffield.lazygit
   winget install -e --id BrechtSanders.WinLibs.POSIX.UCRT
   ```

   The last one is a C compiler, which the syntax highlighting needs.

2. Close PowerShell and open a new window, so the new tools are found.

3. If there is already a Neovim config, move it out of the way:

   ```powershell
   Rename-Item $env:LOCALAPPDATA\nvim nvim.bak
   ```

4. Clone this repo. Log in through the browser if asked:

   ```powershell
   git clone https://github.com/Rijno/nvim-config.git $env:LOCALAPPDATA\nvim
   ```

5. Continue with [First start](#first-start).

## Install on Kubuntu / Ubuntu

1. Install the tools. Neovim comes from snap, because the apt version is often too old:

   ```sh
   sudo apt update
   sudo apt install git curl build-essential ripgrep fd-find fzf
   sudo snap install nvim --classic
   ```

2. Install lazygit (in apt since Ubuntu 25.10; on older versions see the
   [lazygit install page](https://github.com/jesseduffield/lazygit#installation)):

   ```sh
   sudo apt install lazygit
   ```

3. Set up an SSH key for GitHub, if this machine has none:

   ```sh
   ssh-keygen -t ed25519
   cat ~/.ssh/id_ed25519.pub
   ```

   Paste the printed line at <https://github.com/settings/ssh/new>.

4. If there is already a Neovim config, move it out of the way:

   ```sh
   mv ~/.config/nvim ~/.config/nvim.bak
   ```

5. Clone this repo:

   ```sh
   git clone git@github.com:Rijno/nvim-config.git ~/.config/nvim
   ```

6. Continue with [First start](#first-start).

## First start

1. Run `nvim` and wait until all plugins are installed.
2. Run `:Lazy restore` to get the exact plugin versions from `lazy-lock.json`.
3. Restart Neovim and run `:checkhealth lazyvim` to see if a tool is missing.
4. If icons show up as squares, install a [Nerd Font](https://www.nerdfonts.com/) and select it in the terminal settings.
5. For C#, install the [.NET SDK](https://dotnet.microsoft.com/download).

Enabled extras are stored in `lazyvim.json`, so they come along automatically. Change them with `:LazyExtras`.

## Keep machines in sync

Run these in the config folder (`$env:LOCALAPPDATA\nvim` on Windows, `~/.config/nvim` on Linux).

After changing something or updating plugins:

```sh
git add -A
git commit -m "Describe the change"
git push
```

On the other machines:

```sh
git pull
```

Then start `nvim` and run `:Lazy restore`.

## Where things are

| File | What it holds |
| --- | --- |
| `lua/config/options.lua` | Settings, such as absolute line numbers |
| `lua/config/keymaps.lua` | My own key mappings |
| `lua/plugins/` | Extra plugins and plugin settings |
| `lazyvim.json` | Enabled LazyVim extras |
| `lazy-lock.json` | Exact plugin versions |
