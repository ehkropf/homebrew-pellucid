# homebrew-pellucid

Homebrew tap for [Pellucid](https://github.com/ehkropf/Pellucid-Markdown-Viewer), a native macOS markdown viewer.

## Install

```
brew tap ehkropf/pellucid
brew install pellucid
```

Then symlink into `/Applications`:

```
ln -sf $(brew --prefix)/opt/pellucid/Pellucid.app /Applications/Pellucid.app
```
