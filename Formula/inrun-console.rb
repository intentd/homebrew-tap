class InrunConsole < Formula
  desc "Web-based Console for Inrun - visualize and manage your operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.0"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_darwin_arm64.tar.gz"
      sha256 "80ad59266a3ad3e2977a66d41920b34bbb473966fb834bd0dc91835939c81409"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_darwin_amd64.tar.gz"
      sha256 "889e0db7ecc4c173aa0cf4d443bf6c016d2bab72523d832fc786e23fce66b67e"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_linux_arm64.tar.gz"
      sha256 "e55855782d4244f857f65d595a42d4fd997a84c8f286163c235d698e56939dab"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun-console_linux_amd64.tar.gz"
      sha256 "88ee034aa9c48086174782f8b310a476704721bb1e29fe957156ea8be50fa057"
    end
  end
  def install
    bin.install "inrun-console"
  end
  test do
    system "#{bin}/inrun-console", "--help"
  end
end
