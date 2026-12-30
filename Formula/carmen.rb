class Carmen < Formula
  desc "Programming language for music composition, counterpoint, and notation"
  homepage "https://carmen-lang.org"
  url "https://github.com/francescofarina/carmen-lang/archive/refs/tags/v0.19.0.tar.gz"
  sha256 "f5e4b5cbd5a7c3555082c9f3bd0aed623cff1faff3f5584aeec75371012d113a"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carmen --version")
  end
end
