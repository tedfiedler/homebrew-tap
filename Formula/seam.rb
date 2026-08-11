class Seam < Formula
  desc "Tiny scripting language that borrows its batteries from Python and Node"
  homepage "https://github.com/tedfiedler/seam"
  url "https://github.com/tedfiedler/seam/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "5c2b8a837b7a235ca9f28bf34bf060d03bcebd2dc59f0068f540f0115a3ab3eb"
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
