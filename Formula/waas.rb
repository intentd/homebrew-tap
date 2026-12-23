class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "d7684a51ff1d204bdb764b2f1f71813b95b99b1d6fb2e6631df08ab1eca19374"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "0367aa7864c0e803b2bcd3b4970751986f3cf085a5b162fa0adc7e3bf4290de1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "5460d464442148eef321ffda2786aea7f442b9d2d74a9b8406984da327777ccd"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "13aa72212373a99d908dcad5d7240c3dbf71b56f31b62aa56aaa33bf08fdce36"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
