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
      url "https://github.com/release-art/proofpress/releases/download/v0.7.0/proof-pdf-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f91a7b537a439ecaca39d92ac916df3271029fc86f52f81da0ecf9dff010874d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/proofpress/releases/download/v0.7.0/proof-pdf-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36ca6da23a5379cfd4e06122f6dbeb5b3c0baae5e1177e25ab53f54eab52c86d"
    end
    on_arm do
      url "https://github.com/release-art/proofpress/releases/download/v0.7.0/proof-pdf-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a78b62ed7cbbb0c3675cc65b088861fac0b85299a87f826a64b974d9e56c076f"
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
