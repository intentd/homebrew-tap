class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "b4e837527c760178c0a233a13fd5022eed0df7aa107f54ce2b7811e5f2fa9305"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "46a11f947c0e566c7bf058a51dcffe27e732118e0f4cedde2724fa9ebc6305ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "60eee0270ff1f2f4b8273587da617c4f723f2725f160f95bacc1617303e65937"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "75348f80c15383d1e287bdc51a4cc5c6c054dc5cd95bc7f40c2a72ca55c3c2cb"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
