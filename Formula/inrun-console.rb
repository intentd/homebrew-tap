class InrunConsole < Formula
  desc "Web-based Console for Inrun - visualize and manage your operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.0"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_darwin_arm64.tar.gz"
      sha256 "ce5daef41e4307a1505e374a3306a8c3b0aa6ad70550d2b36ca83ef440b9feab"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_darwin_amd64.tar.gz"
      sha256 "74b5c42094d958d414e490be4fa19d24ac0588af9ae2865e79a76d54f1046e65"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_linux_arm64.tar.gz"
      sha256 "0bbc4b55559b4378ec20f101e25fd782b277cbcb2236424f63e3d6a2b2f9fb45"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_linux_amd64.tar.gz"
      sha256 "dfd4ae782e2f17d43734d8534e9e15b088422806f0eb82ac71fff55af89a5740"
    end
  end
  def install
    bin.install "inrun-console"
  end
  test do
    system "#{bin}/inrun-console", "--help"
  end
end
