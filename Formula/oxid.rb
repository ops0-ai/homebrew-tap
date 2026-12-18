class Oxid < Formula
  desc "Infrastructure as code engine for AI agents, runs Terraform-language configs"
  homepage "https://oxid.sh"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.1/oxid-darwin-arm64.tar.gz"
      sha256 "70dda42e25b919e84cbd9799e9dfc595420732415ab1b840633472b9c08a8607"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.1/oxid-darwin-amd64.tar.gz"
      sha256 "a1e7441c5e5dec5ebeeb225249ff401df1b6ffb9cf1f578cac6af360cbff5be7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.1/oxid-linux-musl-arm64.tar.gz"
      sha256 "66f5bd687b0bde59d933ec09a1ccd3396556b61aa538c10c64215966531119f9"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.1/oxid-linux-musl-amd64.tar.gz"
      sha256 "3261690d3c2def002c70ddf6d7a9c22a5ab6370285c35ff7581e6bf853b2a44b"
    end
  end

  def install
    bin.install "oxid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxid --version")
  end
end
