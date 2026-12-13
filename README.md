Install Apple's CLI tools, which are prerequisites for Git and Homebrew

```sh
sudo rm -rf /Library/Developer/CommandLineTools
xcode-select --install
```

## Homebrew

Install Homebrew followed by software listed in `packages/bundle`

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Add `brew` to `PATH` for the current shell (Apple Silicon)

```sh
eval "$(/opt/homebrew/bin/brew shellenv)"
```

In order to install packages pass in the bundle file location

```sh
brew bundle --file ~/Github/dotfiles/packages/bundle
```

In order to bundle installed packages

```sh
brew bundle dump --file ~/Github/dotfiles/packages/bundle --no-dump-vscode --no-describe --force
```
