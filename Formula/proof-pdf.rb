class ProofPdf < Formula
  desc "Verify print PDFs against PDF/X and prepress checks"
  homepage "https://github.com/release-art/proof-pdf"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/release-art/proof-pdf/releases/download/v0.9.0/proof-pdf-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "d739bb3703b101b8c9fe8c01aa65d382d37b6cfcc06b3aa78ecd4fe5f4bba1b5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/proof-pdf/releases/download/v0.9.0/proof-pdf-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef9f7917bf685812a296b2a607277314e414a2cf1e640e7e0a12d28338cd6c83"
    end
    on_arm do
      url "https://github.com/release-art/proof-pdf/releases/download/v0.9.0/proof-pdf-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "347e89cc8137f311ce3fd94575e680e6b5b73838d3125e39d3733aed9e94057e"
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
