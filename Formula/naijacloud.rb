# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.15.0/naijacloud_1.15.0_darwin_arm64.tar.gz"
      sha256 "32aa618112439ec9a57e1d28434e1e325d8a2f74df789c8c1cfb3195c153067d"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.15.0/naijacloud_1.15.0_darwin_amd64.tar.gz"
      sha256 "0ef647ee5ce0db8738908377aaa246963bb977a310037b55aa01150bc04eab88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.15.0/naijacloud_1.15.0_linux_arm64.tar.gz"
      sha256 "64d975d1890ac783cbdde95624e8f8ab7c7d72511315e8a00bfb672ab18148a1"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.15.0/naijacloud_1.15.0_linux_amd64.tar.gz"
      sha256 "d084138cf0d64b0fb917204fc2b0708c9bb7ea329af6cfafadcd4665cbda4344"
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
