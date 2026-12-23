class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "9c09a4b27d28eb4e0d829f3893fb31cb187c8f70ddce542e58d8ec1c5b6ef6fd"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "38a2a68fb9a145209a0fcdfc74da0d2b3fa0ac14862eba44ee6385c5a5334672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "dd20a2440ea4ef4d200dadd84d3d9b45634188b23e38efdb80c3220d7e8df133"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "99442e65a4ea07e2f541765eb046e8651c80d67fc251137e283660b7b81c0220"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
