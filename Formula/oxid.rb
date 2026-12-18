class Oxid < Formula
  desc "Infrastructure as code engine for AI agents, runs Terraform-language configs"
  homepage "https://oxid.sh"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.0/oxid-darwin-arm64.tar.gz"
      sha256 "3eb6567722d24c1b23fa96b62123c99ba9d8fbab9a0e68f56e612d71f7199112"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.0/oxid-darwin-amd64.tar.gz"
      sha256 "fea4ceade85390c3dfe1fd365625f24c8ce5e943f2795484cd09fe7d08cd2714"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.0/oxid-linux-musl-arm64.tar.gz"
      sha256 "b441d50fee8a86081cf0a49b95350e1541b0dc19ce2533376252f0c430536c7b"
    end
    on_intel do
      url "https://github.com/ops0-ai/oxid/releases/download/v0.7.0/oxid-linux-musl-amd64.tar.gz"
      sha256 "ccd6c6aae3a54dec228757c26a716660acd5f2216c18bb6be49bec8db5b327f0"
    end
  end

  def install
    bin.install "oxid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxid --version")
  end
end
