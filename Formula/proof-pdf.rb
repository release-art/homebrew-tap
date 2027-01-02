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
      url "https://github.com/release-art/proofpress/releases/download/v0.8.0/proof-pdf-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "e59fd57187fd96e91f30e559a6b33de557ba1b93fb163ea3baa71f07a464be47"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/proofpress/releases/download/v0.8.0/proof-pdf-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c180e7ea306e1efd3bd51eaf813d2ba935ccdf77fc4714cc804aa2ab61d866c"
    end
    on_arm do
      url "https://github.com/release-art/proofpress/releases/download/v0.8.0/proof-pdf-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0827edb3b8dc3aa15158db1353794bc75e753ce7f6026c518dc7b7b6da1abc87"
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
