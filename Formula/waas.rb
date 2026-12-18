class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_darwin_arm64"
      sha256 "3b41a6af85297eeaefdd5028b61747c47d6922aad1cf87f3987e7c31799c5830"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_darwin_amd64"
      sha256 "a9ff2b035b20bc5afe5939603eedba100302ed2b80c5b13c5dbacae5ecef4317"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_linux_arm64"
      sha256 "075fc823f0f87521829b77e8371f114648d96b0ae925900e7334488c79d42f96"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_linux_amd64"
      sha256 "8ad05b11ebd412435469c8dfdf47bce993185c732899a4c81ab28a21600d94b2"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
