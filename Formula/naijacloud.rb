# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.12.0/naijacloud_1.12.0_darwin_arm64.tar.gz"
      sha256 "1851b24cce446e5886be9fd1114e969c09f99e91a4c667d3798ef29893748a82"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.12.0/naijacloud_1.12.0_darwin_amd64.tar.gz"
      sha256 "3a0a855c67e27ce283a963b4427502b5582b0b4646d570a579ae570b1be1fbcd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.12.0/naijacloud_1.12.0_linux_arm64.tar.gz"
      sha256 "9c9fb51e55345a57a483dfb4397a68ae211f334214248d760c517144a07c9101"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.12.0/naijacloud_1.12.0_linux_amd64.tar.gz"
      sha256 "2f50c45ca61747c310c8f9f282391767f0e04a89f477ed1c450c4b06af6d4c5f"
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
