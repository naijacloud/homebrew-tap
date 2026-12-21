# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.17.0/naijacloud_1.17.0_darwin_arm64.tar.gz"
      sha256 "013ae9db05f3e0d2d86e565a4c2af0f4ad193450cc56facc9885b230f23a9a83"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.17.0/naijacloud_1.17.0_darwin_amd64.tar.gz"
      sha256 "41eda0f827a09752982986b13be98fd0807bec09ecd494f008d72b84804173f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.17.0/naijacloud_1.17.0_linux_arm64.tar.gz"
      sha256 "4406719e084a82276b6e3f50d3a0b366a0c2ff012e85c4117b931cc74ef27172"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.17.0/naijacloud_1.17.0_linux_amd64.tar.gz"
      sha256 "c0a0fde11685732891ff1e980aeea1e65b3a0e01ee660123c98aed4840786f1f"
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
