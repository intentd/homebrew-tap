class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.3/jig_darwin_arm64.tar.gz"
      sha256 "b3e1eb1d9779d5462b807ac8e1e685600f4ad1532b91f5bb834164ebebc3780b"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.3/jig_darwin_amd64.tar.gz"
      sha256 "064513620059eed3ca897fee1728ff9bafc26f6b9504b65bcdb9b96abc2471a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.3/jig_linux_arm64.tar.gz"
      sha256 "75e9235929c8014fb5711b644e183c8cc2530a84ce596dab62a1eb55681e67d1"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.3/jig_linux_amd64.tar.gz"
      sha256 "eaa48d06bb7a6f142da0d907058ebb4dcccca3ebfe03a9f0a9bb577d9c2bad6c"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
