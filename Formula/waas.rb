class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_darwin_arm64"
      sha256 "208ea87980a10615646ed577930315d6e477745abc5de095637895b8301ab408"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_darwin_amd64"
      sha256 "e46eae5b173b49cb574edc55678f63d2ba7a1e3c2b42cb5b074d5be08517016f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_linux_arm64"
      sha256 "40cf3d91dcfa71066632f8444cf290298855ec540d59ed6b0bf691bd75baf037"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.1.0/waas_linux_amd64"
      sha256 "a17b6e11b34e98d4c3712636f996cb090902acd558e7ab31413a0c0077d73e67"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
