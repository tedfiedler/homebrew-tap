class Seam < Formula
  desc "Tiny scripting language that borrows its batteries from Python and Node"
  homepage "https://github.com/tedfiedler/seam"
  url "https://github.com/tedfiedler/seam/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "751aa251bedb6757ca0b563a53f6235d7d46c441fb88af37e23c6d22510b7512"
  license "MIT"
  head "https://github.com/tedfiedler/seam.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/seam --version")
    (testpath/"t.seam").write "print(1 + 1)\n"
    assert_equal "2", shell_output("#{bin}/seam #{testpath}/t.seam").strip
  end
end
