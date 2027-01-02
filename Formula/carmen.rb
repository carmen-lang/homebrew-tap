class Carmen < Formula
  desc "Programming language for music composition, counterpoint, and notation"
  homepage "https://carmen-lang.org"
  url "https://github.com/francescofarina/carmen-lang/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "f4bd5fb960b44986aa7a8d2cc6658cef506c83c0692986ab9f9a8b3d5f905406"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carmen --version")
  end
end
