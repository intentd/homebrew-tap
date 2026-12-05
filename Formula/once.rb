class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "65107b46adc09f2fb7534f06e972483dc1a43469b3bea3cf0742a7f284ca4e5f"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "c75ef1eef6d0f2b848db7ed246d93e9dac1156e08a76f7172969fcfa4e0a74d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "4445ce48949f11838a030d253ab3fa6f15a9887e56317fb64b46fd778cf81133"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "ababcd0042b6f403a18c2688083d2d3962aea25d85b65e24cf4accc06788f50b"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
