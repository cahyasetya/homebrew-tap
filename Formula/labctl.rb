class Labctl < Formula
  desc "Terminal app for running local dev infrastructure on Docker"
  homepage "https://github.com/cahyasetya/labctl"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.4/labctl_v0.1.4_darwin_arm64.tar.gz"
      sha256 "04b1610020e05f019b3fd9964cbbb627392d77c8a809160985282ebc5055f8e8"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.4/labctl_v0.1.4_darwin_amd64.tar.gz"
      sha256 "7614fcff74913e335ef30b1e08f63bb531cf47ea5185a4bad31c083e88b988fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.4/labctl_v0.1.4_linux_arm64.tar.gz"
      sha256 "6a2f8c5dc656286d56a71515109856a623cfdeb67a0639721b3f75625365ffb1"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.4/labctl_v0.1.4_linux_amd64.tar.gz"
      sha256 "737152d1e47b939c0ea171b872d4984d7175aed77d76dbf2afb6343e444ac566"
    end
  end

  def install
    bin.install "labctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labctl --version")
  end
end
