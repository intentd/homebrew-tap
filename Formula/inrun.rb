class Inrun < Formula
  desc "Declarative Runtime for Kubernetes Operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.1"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun_darwin_arm64.tar.gz"
      sha256 "c2afdf4966d70548bc62d9e26cda434d12fff53f1edffe8916d9d18f2aba14c3"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun_darwin_amd64.tar.gz"
      sha256 "85e225c245e1c6e3a8eb8971f45714e792acee0af6d145ce273e74fe3b5328c2"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun_linux_arm64.tar.gz"
      sha256 "2383b6b332be49c297caf48fc8af39c146b2c7c2a84f6caaff5f6afad3f6bd6d"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.1/inrun_linux_amd64.tar.gz"
      sha256 "03fcaca3b55487d1981964e38263f4867069e456841bb58d3b93720320356574"
    end
  end
  def install
    bin.install "inrun"
  end
  test do
    system "#{bin}/inrun", "version"
  end
end
