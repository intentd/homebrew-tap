class InrunConsole < Formula
  desc "Web-based Console for Inrun - visualize and manage your operators"
  homepage "https://github.com/intentd/inrun"
  version "0.1.1"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun-console_darwin_arm64.tar.gz"
      sha256 "634ab06a73a26e5c2da6033a886931a751b9b89c2cb4595d5f730c29078271ab"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun-console_darwin_amd64.tar.gz"
      sha256 "45e615e2d6b4b6b40992139ba6f92ee4942a9bfefbd0e3e1cfa283e9c525ec66"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun-console_linux_arm64.tar.gz"
      sha256 "06c468f30b4f9fcb98893690e0877d0c3a7a414de9d29ad71fe01bc511a2d346"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun-console_linux_amd64.tar.gz"
      sha256 "1c3c365d733bd0d565ba8447d7b5466bb786c07dbc613c5807cbb7e27125fc03"
    end
  end
  def install
    bin.install "inrun-console"
  end
  test do
    system "#{bin}/inrun-console", "--help"
  end
end
