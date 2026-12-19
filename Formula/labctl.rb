class Labctl < Formula
  desc "Terminal app for running local dev infrastructure on Docker"
  homepage "https://github.com/cahyasetya/labctl"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.1/labctl_v0.1.1_darwin_arm64.tar.gz"
      sha256 "f494333dd92b52e1e1b8b049ecd3a75835af62297905a9f399af079a1fce2576"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.1/labctl_v0.1.1_darwin_amd64.tar.gz"
      sha256 "91b94a5bbda81940735353d1dc28e0c640d78e9ffafd61da5198256faa898582"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.1/labctl_v0.1.1_linux_arm64.tar.gz"
      sha256 "1c10452fa789b5aa4346c78ab52fa6df6de43d179802d0c25c10cea9766f6782"
    end
    on_intel do
      url "https://github.com/cahyasetya/labctl/releases/download/v0.1.1/labctl_v0.1.1_linux_amd64.tar.gz"
      sha256 "b4829e9a683a83628a012bcb2a5cde0912635ad7894c49e6742b16a0bd9e7097"
    end
  end

  def install
    bin.install "labctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labctl --version")
  end
end
