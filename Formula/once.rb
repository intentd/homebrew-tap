class Once < Formula
  desc "Run it once, however many replicas start"
  homepage "https://github.com/intentd/once"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_arm64.tar.gz"
      sha256 "5aa3bcb66e9b4b783607c54f11bb53f23ea19e46262cd5482bffb931de964831"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_darwin_amd64.tar.gz"
      sha256 "7116f3e7ef4460400a78dde04bde13b5d00558c2a57f35861c91cb2030cf379b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_arm64.tar.gz"
      sha256 "7e3043bd92245b9c962473fb440ae0207e6aebe13726c9a18222dcb94ffbfe41"
    end
    on_intel do
      url "https://github.com/intentd/once/releases/download/v0.1.0/once_linux_amd64.tar.gz"
      sha256 "5b7f33047ccb8fd1ce4474616d6ccdfe9db5d66a48e3d02aeb55de3e047fb3e6"
    end
  end

  def install
    bin.install "once"
  end

  test do
    system "#{bin}/once", "version"
  end
end
