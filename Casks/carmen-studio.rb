cask "carmen-studio" do
  version "0.1.0-preview.13"
  sha256 "7c6e992404239c92f1f6851aac4d191e5bd69501ba29d9d273368c0f36e5e896"

  url "https://github.com/francescofarina/carmen-studio/releases/download/v#{version}/Carmen-Studio-Preview-arm64.zip"
  name "Carmen Studio"
  desc "macOS composition workspace for the Carmen music programming language"
  homepage "https://carmen-lang.org/studio"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Carmen Studio Preview/Carmen Studio.app"

  caveats <<~EOS
    Carmen Studio is currently an unsigned development preview.
    If macOS blocks the first launch, run:
      xattr -cr "/Applications/Carmen Studio.app"
    or open System Settings -> Privacy & Security -> Open Anyway.

    For engraved notation and PDF export, install LilyPond:
      brew install lilypond
  EOS
end
