class Jaeger < Formula
  desc "Distributed tracing backend and UI"
  homepage "https://www.jaegertracing.io/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jaegertracing/jaeger/releases/download/v2.23.0/jaeger-2.23.0-darwin-arm64.tar.gz"
      sha256 "ed4f00636e5a909cf8ce3fcdaf26a1ea7977163fe29da8fb5031b37a6a9682c4"
    end
    on_intel do
      url "https://github.com/jaegertracing/jaeger/releases/download/v2.23.0/jaeger-2.23.0-darwin-amd64.tar.gz"
      sha256 "adbb03574cb3cd426cde05f610a59f1b0583ac15ec5ce0448686f005e556d236"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jaegertracing/jaeger/releases/download/v2.23.0/jaeger-2.23.0-linux-amd64.tar.gz"
      sha256 "4b7bd152ed31d2205e4e73b873d289c61cd3fabaecc86443070143448d40b753"
    end
    on_arm do
      url "https://github.com/jaegertracing/jaeger/releases/download/v2.23.0/jaeger-2.23.0-linux-arm64.tar.gz"
      sha256 "cae0446021462a6da5e1dc2663d047450cb5974e4e398886d2adcaca05d26ab7"
    end
  end

  def install
    bin.install "jaeger"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jaeger version 2>&1")
  end
end
