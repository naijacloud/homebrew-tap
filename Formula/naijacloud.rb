# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.18.0/naijacloud_1.18.0_darwin_arm64.tar.gz"
      sha256 "ba156875ed2305feb1a57caa35171cf164247e716a0f63711cceb6171c94b686"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.18.0/naijacloud_1.18.0_darwin_amd64.tar.gz"
      sha256 "2b92ecf82d075a09c020eb81f5a3886e0a0d4e3cdb52c304479e43a5d94572d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.18.0/naijacloud_1.18.0_linux_arm64.tar.gz"
      sha256 "80f4686b4ba008e1304b6f2ba5f34ebeff3206da3ccbad73751ff7147c13d5ba"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.18.0/naijacloud_1.18.0_linux_amd64.tar.gz"
      sha256 "5492419b2fc7fa3f8dcd9a1a37bbb2e83208c981af21fedc1a71bbd6debe8957"
    end
  end

  def install
    bin.install "naijacloud"
    # Short alias for the same executable. The archive already ships an `njc`
    # symlink, but it is recreated here so the formula states the link it owns
    # rather than depending on what tar happened to unpack.
    bin.install_symlink bin/"naijacloud" => "njc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/naijacloud --version")
    # The alias must be a working entrypoint, not just a link that exists.
    assert_match version.to_s, shell_output("#{bin}/njc --version")
    # `whoami` exits 1 when nobody is logged in, which is the expected state in
    # a sandboxed test; asserting on the message keeps the check offline.
    assert_match "Not logged in", shell_output("#{bin}/naijacloud whoami", 1)
  end
end
