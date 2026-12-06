class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "ae18917869a152e7db739c2e2eba842ee92086ee372aeb2b68d89bf3b38f7159"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "80db484be1878d347c3ae248be9befa24edb2b5d3063ed487b4707a814ee5b3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "3e00041d540a198f2821492e18819ebb452a69882a46e2206be9ce964013c719"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "3eb08ab94eb023c021a31e07c78d5d687039ff765ba661fceae5f26d221d49fb"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
