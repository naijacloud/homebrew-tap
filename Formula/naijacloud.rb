# Rendered by scripts/render-packaging.mjs and committed to the tap repository
# (Pherwerz/homebrew-tap), which is what makes `brew install naijacloud` work.
#
# Binary-only formula: the bottle IS the release archive, so Homebrew downloads
# and unpacks rather than compiling anything.
class Naijacloud < Formula
  desc "Deploy and manage NaijaCloud hosting from the terminal, and over MCP"
  homepage "https://naijacloud.com"
  version "1.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.13.0/naijacloud_1.13.0_darwin_arm64.tar.gz"
      sha256 "413be37b172c43774f331576b02a63950d012db9487fa889c0242725cf1acc44"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.13.0/naijacloud_1.13.0_darwin_amd64.tar.gz"
      sha256 "caca900be30d9d78edceeebdc098994b1a5a16a6c3541836a0758cd111acb33c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.13.0/naijacloud_1.13.0_linux_arm64.tar.gz"
      sha256 "446a42fee140354b7ba2a08f15c8c8ae7f052837ce35b4f6a7893368a3b3aecf"
    end

    on_intel do
      url "https://github.com/naijacloud/nc-cli/releases/download/v1.13.0/naijacloud_1.13.0_linux_amd64.tar.gz"
      sha256 "2aba0c88086c4933c20bdfa5e05d2566ea06fd9a0f639e7faa4f839087dfc1b2"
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
