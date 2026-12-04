class TfProject < Formula
  desc "Terraform/OpenTofu wrapper with one slot per tfvars environment"
  homepage "https://github.com/release-art/tf-project"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.0/tf-project-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "4dd474e255396f97c23d4e1f5ad2ba80e73d9ecb70994849a0ec8a160e52f6c7"
    end
    on_intel do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.0/tf-project-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "abae9e05c63235dc9c91ea38dc0fedef813245f225c948e2871fa353f4d238e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.0/tf-project-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d242aaa5effff7a433c82246d8c14c22b4a6a5fcaf4e15ecc86e9c11f3b26cc1"
    end
    on_arm do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.0/tf-project-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f85a3ff092ed989b14602376745e6af049bc3c21c429ac4211a128b13b40cf0"
    end
  end

  def install
    bin.install "tf-project", "tfp"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tfp --version").strip
    assert_match "Could not find tf_project.toml", shell_output("#{bin}/tfp status 2>&1", 1)
  end
end
