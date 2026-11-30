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
      url "https://github.com/release-art/proofpress/releases/download/v0.5.0/proof-pdf-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "978cfabc5546c78963bd041d8f8b6024d60644e70f0be364a344d1b976ef8948"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/proofpress/releases/download/v0.5.0/proof-pdf-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76db485202d1328e3cc7b4eb6046ed37757dc0dc1f9b1abf5baad04e8fec1152"
    end
    on_arm do
      url "https://github.com/release-art/proofpress/releases/download/v0.5.0/proof-pdf-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3bcb2efd803856c4a2c2c212d9384c2a9642934cf8ad34a41b047e9473bd34d"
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
