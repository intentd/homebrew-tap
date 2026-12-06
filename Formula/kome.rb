class Kome < Formula
  desc "Migrate stored Kubernetes objects between schemas, reversibly"
  homepage "https://github.com/intentd/kome"
  version ""
  license "Apache-2.0"
  on_macos do
    on_arm do
      url "https://github.com/intentd/kome/releases/download//kome_darwin_arm64.tar.gz"
      sha256 "b37c8c83c47f9872402370e4a81779984ab3154b3311df994fe0be896878318e"
    end
    on_intel do
      url "https://github.com/intentd/kome/releases/download//kome_darwin_amd64.tar.gz"
      sha256 "5e40c43cf149d8f683ca47e5e2fc5d04c407c3d7b7d45de6e90ac15384f5afd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/intentd/kome/releases/download//kome_linux_arm64.tar.gz"
      sha256 "d1f405151b5d21ceb8521b3a7cd7aa0be06b47ff83842a9518a7bbf3262099d0"
    end
    on_intel do
      url "https://github.com/intentd/kome/releases/download//kome_linux_amd64.tar.gz"
      sha256 "18df07b777d76d0de25f17405504bfb1a94c81e1705a559e5d08207ef8e3a8c6"
    end
  end
  def install
    bin.install "kome"
  end
  test do
    system "#{bin}/kome", "version"
  end
end
