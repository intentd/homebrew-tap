class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_darwin_arm64.tar.gz"
      sha256 "9d37c6308f39dda2b8de1312156871d4d78d30f17b1e1ab2d2bc3155a198ce0b"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_darwin_amd64.tar.gz"
      sha256 "85c826d374557990c12e51082f3e2644ae69fbcfb1c71b4c82e8f9f34442291f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_linux_arm64.tar.gz"
      sha256 "f49ec80b73b53cf40f678f04b83c2ddbbc2dddb98534caf85684ba4eb6932991"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.1.0/jig_linux_amd64.tar.gz"
      sha256 "0557901a09bdd99afc7810ebc8d319af4c314090fb638b0632e6743a656a2b3e"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
