class Inrun < Formula
  desc "Declarative Runtime for Kubernetes Operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.0"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_darwin_arm64.tar.gz"
      sha256 "52e524764683e019241bae3c77cd61487aec06955d21a6935c783a90215c0bb1"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_darwin_amd64.tar.gz"
      sha256 "1112c9dd87dfa35fe802f8eee9bf38fb102e098a687827384834c64949c19779"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_linux_arm64.tar.gz"
      sha256 "ef9d0deea740e0a761a3cb4f20383ee7a28776fd37cd32561943bf36cfad2f24"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_linux_amd64.tar.gz"
      sha256 "5c7c073a90327efd007a0b24e64ed23086070f5701907437b189d5312a2e83a2"
    end
  end
  def install
    bin.install "inrun"
  end
  test do
    system "#{bin}/inrun", "version"
  end
end
