class Hatchbox < Formula
  desc "Heroku-style command line for Hatchbox"
  homepage "https://github.com/joshmn/hatchbox-cli"
  version "2.0.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/joshmn/hatchbox-cli/releases/download/v2.0.1/hatchbox_2.0.1_darwin_arm64.tar.gz"
    sha256 "7b7990255ddce066e367f7da0f65dea9c7f6e99bf7efa4e1d8042877ba47b6d5"
  end

  on_linux do
    on_arm do
      url "https://github.com/joshmn/hatchbox-cli/releases/download/v2.0.1/hatchbox_2.0.1_linux_arm64.tar.gz"
      sha256 "d7b59cb7d938ac2ddebfcfae62537ab437dfa979b3facf96ab706c26f9b61967"
    end

    on_intel do
      url "https://github.com/joshmn/hatchbox-cli/releases/download/v2.0.1/hatchbox_2.0.1_linux_amd64.tar.gz"
      sha256 "c97ac3dda6db8124b9205f87a87ab2bcc55b5a59ebaeec1de9770b9ee3946984"
    end
  end

  def install
    bin.install "hatchbox"
  end

  test do
    assert_match "hatchbox/#{version}", shell_output("#{bin}/hatchbox --version")
  end
end
