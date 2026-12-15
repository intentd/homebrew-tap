class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.1/once_darwin_arm64.tar.gz"
      sha256 "24bb272970ee1042a04e191f422f339f7bcb805452801db7a52f954e7eda035a"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.1/once_darwin_amd64.tar.gz"
      sha256 "62289521dda9ae98424fc09e4a43e8ffb2d2d38f843299c01c0d92275aa0281f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.1/once_linux_arm64.tar.gz"
      sha256 "69f8f8a0bc65d7593acabac9d22b20ad8c58da60d4a3299cbc0b12a3556c8c69"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.1/once_linux_amd64.tar.gz"
      sha256 "a3561c89c31f94a0dd4d7d7746916d0af480e4896d45e555496f337286074ae2"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
