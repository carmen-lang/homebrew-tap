class Carmen < Formula
  desc "Programming language for music composition, counterpoint, and notation"
  homepage "https://carmen-lang.org"
  url "https://github.com/francescofarina/carmen-lang/archive/refs/tags/v0.14.4.tar.gz"
  sha256 "52bc3dd472cd065dd4b28fa9447143005f48db93fac087abff68e7e0f9412dc4"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carmen --version")
  end
end
