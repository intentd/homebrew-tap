class InrunConsole < Formula
  desc "Web-based Console for Inrun - visualize and manage your operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.1"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun-console_darwin_arm64.tar.gz"
      sha256 "ecf71d5b44930cac8c6d8a68abd090c1959ba0242bb6ba5d06e41d1a279a0a4a"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun-console_darwin_amd64.tar.gz"
      sha256 "5287a10284cfb29002d699eb257c762ce5c20e7e46201794825b83f307ed72b7"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun-console_linux_arm64.tar.gz"
      sha256 "bbebf262d6d7fb637b11153022dcb15902dc49fc453494c56beb1f3b04b3528a"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun-console_linux_amd64.tar.gz"
      sha256 "dc24ba0b58facdc85321dcb5b5bae87514220ef7656ad8f82ccbec13af8cd06a"
    end
  end
  def install
    bin.install "inrun-console"
  end
  test do
    system "#{bin}/inrun-console", "--help"
  end
end
