# homebrew-pick-upgrade

A [Homebrew](https://brew.sh) external command that lets you pick which
outdated formulae and casks to upgrade, with `brew info` shown next to the
list.

```sh
brew pick-upgrade
```

```
 Space/Tab: select  a: select all  d: deselect all  Enter: upgrade  q/Esc: quit
▌  libgit2         1.9.7_3   →  1.9.8         │ ==> firefox: 162.0 → 162.0.1
▌  vim             9.2.1519  →  9.2.1531      │ Web browser
▌✔ firefox         162.0     →  162.0.1  cask │ https://www.mozilla.org/firefox/
▌  slack           4.52.155  →  4.53.304 cask │ Installed (on request)
                                              │ ...
```

`brew upgrade` upgrades everything, and `brew upgrade <name>...` makes you type
the names. `brew pick-upgrade` sits in between: it shows what is outdated, lets
you look at each item, and upgrades only the ones you check.

## Requirements

- Homebrew (tested with 7.0)
- [fzf](https://github.com/junegunn/fzf) (tested with 0.76; needs `--no-input`)
- [jq](https://jqlang.org)
- Bash (the macOS system `/bin/bash` 3.2 is fine)

## Installation

```sh
brew install fzf jq
brew tap mythosil/pick-upgrade
brew trust --command mythosil/pick-upgrade/pick-upgrade
```

The last step is needed because Homebrew only runs commands from third-party
taps after you trust them. Run `brew trust mythosil/pick-upgrade` instead to
trust the whole tap.

## Usage

```sh
brew pick-upgrade
```

1. `brew update` runs first, so the list is current.
2. Every formula and cask that `brew outdated` reports is listed: installed
   version, latest version, and a `cask` or `pinned` tag.
3. Move with <kbd>↑</kbd>/<kbd>↓</kbd> or <kbd>j</kbd>/<kbd>k</kbd>. The pane
   beside the list shows `brew info` for the item under the cursor.
4. Check items and press <kbd>Enter</kbd>. Formulae are upgraded with
   `brew upgrade --formula`, then casks with `brew upgrade --cask`.

| Key                                                   | Action                             |
| ----------------------------------------------------- | ---------------------------------- |
| <kbd>↑</kbd> <kbd>↓</kbd> / <kbd>j</kbd> <kbd>k</kbd> | Move the cursor                    |
| <kbd>Space</kbd>                                      | Check / uncheck (the cursor stays) |
| <kbd>Tab</kbd>                                        | Check / uncheck and move down      |
| <kbd>a</kbd> / <kbd>d</kbd>                           | Check all / uncheck all            |
| <kbd>Enter</kbd>                                      | Upgrade the checked items          |
| <kbd>q</kbd> / <kbd>Esc</kbd>                         | Quit without upgrading             |

<kbd>Enter</kbd> does nothing until at least one item is checked, and the mouse
is disabled, so a stray click never starts an upgrade.

The info pane sits to the right when the terminal is at least 120 columns
wide, and below the list otherwise.

## Notes

- The list is exactly what `brew outdated` reports, so the same casks are
  included or left out as there.
- Pinned formulae are listed with a `pinned` tag. If you check one,
  `brew upgrade` refuses it with "Not upgrading 1 pinned package". Run
  `brew unpin <name>` first.
- `brew info` for every listed item is fetched in the background when the
  screen opens, so moving the cursor does not wait for it.

## Development

The command is a single Bash script, `cmd/brew-pick-upgrade`. To try a local
checkout, link it onto your `PATH` (Homebrew prefers a `brew-*` executable on
`PATH` over the tapped one):

```sh
ln -s "$PWD/cmd/brew-pick-upgrade" ~/.local/bin/brew-pick-upgrade
```

Run the checks before committing:

```sh
make check        # both of the below
make syntax       # bash -n
make shellcheck   # ShellCheck
```

`make shellcheck` needs [ShellCheck](https://www.shellcheck.net) installed
(`brew install shellcheck`) and fails if it is not found.

## License

[MIT](LICENSE)
