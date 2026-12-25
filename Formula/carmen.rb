class Carmen < Formula
  desc "Programming language for music composition, counterpoint, and notation"
  homepage "https://carmen-lang.org"
  url "https://github.com/francescofarina/carmen-lang/archive/refs/tags/v0.15.5.tar.gz"
  sha256 "599827de3908c44b73cb0e5106bc49d4540cf954adbff1fa54620a6254e31421"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carmen --version")
  end
end
