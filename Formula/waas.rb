class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "ac6c04ddfb4822dc54eeecd16ffc8934c4a4307f25fa0859611c15668e2d4964"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "2a5a0b15574a2f8ff765c058d4a848024a95183631734a6cf4ab7d80914812f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "55e741f5880d9211b27785b451b333fe2d2e924d8cf38faa7c7c9f2110a56c5c"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "80c5154fdd95d42ff5766036f1d17dec6ac7130a2af3c46eaff0404d7166b248"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
