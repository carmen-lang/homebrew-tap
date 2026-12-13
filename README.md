# Homebrew Tap for Carmen

Official Homebrew tap for the [Carmen](https://carmen-lang.org) music programming language CLI and [Carmen Studio](https://carmen-lang.org/studio) for macOS.

## Install Carmen Studio (macOS 14+, Apple silicon)

```sh
brew install --cask francescofarina/tap/carmen-studio
```

If macOS blocks the unsigned preview on first launch, open **System Settings → Privacy & Security → Open Anyway** or run:

```sh
xattr -cr "/Applications/Carmen Studio.app"
```

For engraved PDF notation in Studio, install LilyPond alongside it:

```sh
brew install lilypond
```

## Install the Carmen CLI (`carmen`)

```sh
brew install francescofarina/tap/carmen
```
