class Jig < Formula
  desc "Compose's simplicity, on the Kubernetes your app runs on"
  homepage "https://github.com/intentd/jig"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_darwin_arm64.tar.gz"
      sha256 "560443ed011cadc6b409ae8bd750eb3747c29769b6c9b9125c762f0016229a3e"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_darwin_amd64.tar.gz"
      sha256 "9bad1933378f31d2e74122e1e1b2bbcff87bea4a39c41ffe8ac9d126c8dc3f71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_linux_arm64.tar.gz"
      sha256 "220176ff5dfbfc03890a2249848b2362ae42346839bdd4101e367a76c0395701"
    end
    on_intel do
      url "https://github.com/intentd/jig/releases/download/v0.2.1/jig_linux_amd64.tar.gz"
      sha256 "4e9abbd24b30e3208988115eb0b1c0991a97aabf43440e6038eb26ca136e0835"
    end
  end

  def install
    bin.install "jig"
  end

  test do
    system "#{bin}/jig", "version"
  end
end
