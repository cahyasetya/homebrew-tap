class Labctl < Formula
  desc "Terminal app for running local dev infrastructure on Docker"
  homepage "https://github.com/cahyasetya/labctl"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.2/labctl_v0.1.2_darwin_arm64.tar.gz"
      sha256 "596e2a4b3220e96ade168b3221efe21e18e098ed1807f9ea49782939433c3559"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.2/labctl_v0.1.2_darwin_amd64.tar.gz"
      sha256 "be7dad603c8741972b343c5007e981e67f5cc21b3b47174751428766c1918b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.2/labctl_v0.1.2_linux_arm64.tar.gz"
      sha256 "45a6ffa13ccfd6ba3d61d104f4a123aef6768de16100e21a76b15455650f7feb"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.2/labctl_v0.1.2_linux_amd64.tar.gz"
      sha256 "d0a237f55bf8ff4757f58ec2e488c01212d207368d114c8ca8c1919a87c45f1b"
    end
  end

  def install
    bin.install "labctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labctl --version")
  end
end
