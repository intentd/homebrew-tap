class Inrun < Formula
  desc "Declarative Runtime for Kubernetes Operators"
  homepage "https://github.com/intentd/inrun"
  version "0.1.1"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun_darwin_arm64.tar.gz"
      sha256 "8f21cd7e21c7714ad974b92f2a2540d34c4dd4618e7cf170415d823173f00f85"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun_darwin_amd64.tar.gz"
      sha256 "45927288d1b8b0572aa8dc148440a66957c873763d58495e10aaf4662426a3d5"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun_linux_arm64.tar.gz"
      sha256 "df8eb2d403593920e8643b55b5960142834d44e139363e90115eb9e4783bfdd5"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.1.1/inrun_linux_amd64.tar.gz"
      sha256 "8822033153eaa4492251c39a282d85914fdb1887fe37e02c57b395defb4373e1"
    end
  end
  def install
    bin.install "inrun"
  end
  test do
    system "#{bin}/inrun", "version"
  end
end
