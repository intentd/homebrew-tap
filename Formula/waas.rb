class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "f58ff4e7b58dbb3c8924d01d7f034d416dc498d317a618059816a35ee01803c0"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "8c257f1324a485b554694e518836c0717d40e574c0d11bdb75c0783232da2852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "4d42ebe340847961e4614f19dd6b961df856528a4e7ead28717f44732d6f6f3c"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "480169de3733277442ae3a9e0b461255a8b82d5cc32681abdba29479de153ccd"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
