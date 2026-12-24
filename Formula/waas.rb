class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "5d0a6d6841a5c20e841c8aed61ca31bc236fca530c0b36d41280c524a3ea9d92"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "b318ac7056d0909339596fbbee1b9f8558bd26a6600c8947b2cf197a21349a7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "f8ceffbfc8f5675b607776302fa265b0d0b5be47d63575258b806fa230959848"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "149661a42b1976251c978337f26467c2d2b60161d800f33492b0c416848254fc"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
