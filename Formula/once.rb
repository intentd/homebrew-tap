class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.2/once_darwin_arm64.tar.gz"
      sha256 "56bd53e3a846577433fff87fbf183a4ea85a23f2a57aabff39a93684f15a8568"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.2/once_darwin_amd64.tar.gz"
      sha256 "d65a97a3c0af361dbab309f27d041fc8d2f6537a0780e9ef0a391594013e9624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.2/once_linux_arm64.tar.gz"
      sha256 "892d196eb159a9935c87f4c69dae3595661de3c6c3eb78798e763342b89797ed"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.2/once_linux_amd64.tar.gz"
      sha256 "87b6104b02360307dec9819797cd3cedc062174705f4567447199240075a74c2"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
