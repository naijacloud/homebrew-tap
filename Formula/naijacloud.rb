# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.16.0/naijacloud_1.16.0_darwin_arm64.tar.gz"
      sha256 "844cf47bd910c18d0a4ac04205b1bc97260cbdd137f89748eff8c7b98b9be294"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.16.0/naijacloud_1.16.0_darwin_amd64.tar.gz"
      sha256 "24b879aebd1e76650e0bd98c7aaf4c89e48460f589222a17db914d2960cdd6b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.16.0/naijacloud_1.16.0_linux_arm64.tar.gz"
      sha256 "8581147bc8eb641cd349239685ae195ebeb89e56de6189e981c8ac8b226969e8"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.16.0/naijacloud_1.16.0_linux_amd64.tar.gz"
      sha256 "1bf5a14fc0c9e45ef35563aeff3d54133c2874def4a30f3eacfcc17ec68be2d3"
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
