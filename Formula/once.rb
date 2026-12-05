class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "1f98452e938c7d3e2ba72bd32de5aeedb5c8dbe70958c90dad1abcec7e513521"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "e1599f80e84248352de4577dacb96fc2dfc39d3b5e83a17d6071b901ce227f73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "fd530032f5524050c7d469c2340019db4402dfa4f710c5d68fb6cffaa2a21f76"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "5c87fde21ce93eb839413c5fc1193cad91725bad25ca305eca113d27ff43acff"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
