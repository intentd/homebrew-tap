class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "cf1542a7ff6af76708b56ba4cea940a7c6e90a94b37e55e467613aacdddcc19b"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "1324ae68039ad6f2d8338dfc68235c670997ea786a78bf60480289c3cc51a1e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "be24e9011d0dcd0dade1b5a8a8f1f5802859da9e822a61989134e9d605176d01"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "6f39ed6e067cbee6776c21d979506fa03b9eb70314c72c4b59644bc150ed8893"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
