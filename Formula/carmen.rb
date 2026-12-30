class Carmen < Formula
  desc "Programming language for music composition, counterpoint, and notation"
  homepage "https://carmen-lang.org"
  url "https://github.com/francescofarina/carmen-lang/archive/refs/tags/v0.19.1.tar.gz"
  sha256 "b9daa97814714acb875eb6a60d232be919907b15069f1b3fe82710a148e52021"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carmen --version")
  end
end
