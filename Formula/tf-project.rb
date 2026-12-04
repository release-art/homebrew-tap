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
      url "https://github.com/release-art/tf-project/releases/download/v0.5.1/tf-project-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "0c2be30752c80a09d784394c7264f7520ec85369c643b533a116e18f1c08f2ff"
    end
    on_intel do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.1/tf-project-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "9c1101a35bc628c695e0f9248815e9080f33e31ed8459ccf772d633e44a57c67"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.1/tf-project-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2aa06c205409d896843ef0220be8e7482701b637f3c313b1d4a570e303c5adf4"
    end
    on_arm do
      url "https://github.com/release-art/tf-project/releases/download/v0.5.1/tf-project-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d0570004292eb665da7ffd0dcbf2c8ffd13e61c8c8b952fcf9722536973d993"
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
