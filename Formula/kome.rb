class Kome < Formula
  desc "Migrate stored Kubernetes objects between schemas, reversibly"
  homepage "https://github.com/intentd/kome"
  version ""
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/intentd/kome/releases/download//kome_darwin_arm64.tar.gz"
      sha256 "fc6c07e26f36b479084eee4696fba614a6e0fc7210dee422f7445972b48a1c31"
    end
    on_intel do
      url "https://github.com/intentd/kome/releases/download//kome_darwin_amd64.tar.gz"
      sha256 "a543e03b9d72773e77505448efbc5b95c454fa162fe47896f73fa05a628ae6a7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/intentd/kome/releases/download//kome_linux_arm64.tar.gz"
      sha256 "39551e3f6204a242c153a93df6e98dfcc963851471f7e76cd5c2073365dd5887"
    end
    on_intel do
      url "https://github.com/intentd/kome/releases/download//kome_linux_amd64.tar.gz"
      sha256 "c6f147dbee39c3588892874af2b2add12e0d10c149463312a1921b3ab94f7715"
    end
  end
  def install
    bin.install "kome"
  end
  test do
    system "#{bin}/kome", "version"
  end
end
