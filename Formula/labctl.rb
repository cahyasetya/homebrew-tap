class Labctl < Formula
  desc "Terminal app for running local dev infrastructure on Docker"
  homepage "https://github.com/cahyasetya/labctl"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.3/labctl_v0.1.3_darwin_arm64.tar.gz"
      sha256 "a8d7948e08f1c11bac344799eb680d01da0f432a19bc85573d9f06ac3e885be7"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.3/labctl_v0.1.3_darwin_amd64.tar.gz"
      sha256 "9140888eed8f5e7cb99ee4940ce7738cdb96ef31e98dcdf7746f8352a79f7116"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.3/labctl_v0.1.3_linux_arm64.tar.gz"
      sha256 "b7b7b21b8aa84ce023e85855eaee59da86ee68dc132af81ee30d7ff65698a84d"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.3/labctl_v0.1.3_linux_amd64.tar.gz"
      sha256 "1f16242c93b97063c538d8789a8c538ee8970e0e35fa63edb638374a4200bb1c"
    end
  end

  def install
    bin.install "labctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labctl --version")
  end
end
