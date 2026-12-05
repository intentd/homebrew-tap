class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "ccf35a3e16251056c408cf0ca29090e3b0f4808292e5278827b8e1d79ae0ef2f"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "f505c99e94c5e9f75ad947f59b1cec99a2684183dfdc10aeb59a0812aeae0135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "6cb05600176d0d6d50c877299ae30553507a135f36bd1c9e471fb6ba6f31101c"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "fd4fd99171d4ad90b42fa2a810a0dc09fa077a43e06b9e2b0c4ff0af17bc586f"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
