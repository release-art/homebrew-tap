class OtelcolContrib < Formula
  desc "OpenTelemetry Collector, contrib distribution"
  homepage "https://github.com/open-telemetry/opentelemetry-collector-releases"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_darwin_arm64.tar.gz"
      sha256 "0b4da1f3a069c99d4c065ddead9247c8a10a85c10879b439231ff4057db1b798"
    end
    on_intel do
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_darwin_amd64.tar.gz"
      sha256 "9178fbdcd8ea5a1cad80bb5bfa9d5c979304967e5a76444bb540e439a562e788"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_linux_amd64.tar.gz"
      sha256 "d18d46290e760f6bdd3bed1a5d867e3431609532f429976d70082f37418872b8"
    end
    on_arm do
      url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.167.0/otelcol-contrib_0.167.0_linux_arm64.tar.gz"
      sha256 "2d5c09d39b8bfb3d5d86c6d5646388ffbd59c08262129e1efa0e24a969ee14ad"
    end
  end

  def install
    bin.install "otelcol-contrib"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/otelcol-contrib --version")
    assert_match "redaction", shell_output("#{bin}/otelcol-contrib components")
  end
end
