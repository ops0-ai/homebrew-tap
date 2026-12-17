class Oxid < Formula
  desc "Infrastructure as code engine for AI agents, runs Terraform-language configs"
  homepage "https://oxid.sh"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.6.0/oxid-darwin-arm64.tar.gz"
      sha256 "5a6b8e047edefe24dc746e7c243e1261e94272206ae14f93b86a9aca8f7f97d5"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.6.0/oxid-darwin-amd64.tar.gz"
      sha256 "4844bdae939b331fd89ba67923caabbf2f467aa6dbf056b9a3d5ea90c0363b6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.6.0/oxid-linux-musl-arm64.tar.gz"
      sha256 "d71d093a2c50498600bf674cc6116bf0afde3d4df697e25d34dd2f1db6d36b70"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.6.0/oxid-linux-musl-amd64.tar.gz"
      sha256 "3dbdd953d3b6dd968bb1122de1116457f006b2a55a113bd3fe14da6a6171cae8"
    end
  end

  def install
    bin.install "oxid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxid --version")
  end
end
