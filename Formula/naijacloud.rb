# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.14.0/naijacloud_1.14.0_darwin_arm64.tar.gz"
      sha256 "6ca0695412e698ab22512af176ef7b773200dc858cadd750634fab437847079b"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.14.0/naijacloud_1.14.0_darwin_amd64.tar.gz"
      sha256 "92a0c67e6e79cf6e70437c0cf282da1f5d51e29633a6c9749d24fdea68356d5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.14.0/naijacloud_1.14.0_linux_arm64.tar.gz"
      sha256 "76dc231eda66f72426da14e7eb6e89f76a7656ceb490fbf133f5b29dc9e6a38f"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.14.0/naijacloud_1.14.0_linux_amd64.tar.gz"
      sha256 "f6c5135b5d02d543c828e2fb1896e9acbb7eac4f3774df831aa309e68870aecc"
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
