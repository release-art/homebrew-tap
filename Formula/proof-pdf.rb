class ProofPdf < Formula
  desc "Verify print PDFs against PDF/X and prepress checks"
  homepage "https://github.com/release-art/proofpress"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/release-art/proofpress/releases/download/v0.6.0/proof-pdf-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "629ee2ae12f8ac892e8b691383b49a5af2a1c4c6d76c5b360053fcbd371f65fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/proofpress/releases/download/v0.6.0/proof-pdf-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cb31f94430695d19158f30214e2921c3739d6a6204da810bb5caa2d855091b5"
    end
    on_arm do
      url "https://github.com/release-art/proofpress/releases/download/v0.6.0/proof-pdf-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e64b6927d3f6eed28fd9758c83f12d9bef6bd517524b7ae057ed91f7e692056"
    end
  end

  def install
    bin.install "proof-pdf"
  end

  test do
    assert_equal "proof-pdf #{version}", shell_output("#{bin}/proof-pdf --version").strip
    (testpath/"empty.pdf").write ""
    shell_output("#{bin}/proof-pdf verify #{testpath}/empty.pdf", 2)
  end
end
