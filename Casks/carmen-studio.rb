cask "carmen-studio" do
  version "0.1.0-preview.18"
  sha256 "4966a7172c9398498b9b0c304114f487b89adbdec41265a5caa35596b6862837"

  url "https://github.com/francescofarina/carmen-studio/releases/download/v#{version}/Carmen-Studio-Preview-arm64.zip",
      verified: "github.com/francescofarina/carmen-studio/"
  name "Carmen Studio"
  desc "Compose, audition and engrave Carmen scores"
  homepage "https://carmen-lang.org/studio"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Carmen Studio Preview/Carmen Studio.app"

  caveats <<~EOS
    If macOS blocks this unsigned preview, open System Settings → Privacy & Security → Open Anyway.
    Instant notation and its PDF export are built in. For optional LilyPond engraving,
    install LilyPond separately with brew install lilypond. If needed, select bin/lilypond
    in Carmen Studio → Settings → Notation → Choose LilyPond…
  EOS
end
