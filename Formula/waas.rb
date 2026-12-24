class waas < Formula
  desc "Software delivery for GitOps, defined and recorded in Git."
  homepage "https://github.com/intentd/waas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_arm64"
      sha256 "81c03985f52bad38098363687767605eee6c3db56231df3304ceeb11c3622570"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_darwin_amd64"
      sha256 "30d47b4414dbb85e1b6c787e11edbb0629b6e01018a4fb258f81b7c79f354329"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_arm64"
      sha256 "c0bb714c5530b0aaaab4bbf3892f703700ecaa86f2eac81e0e56a77460c50d13"
    end
    on_intel do
      url "https://github.com/intentd/waas/releases/download/v0.2.0/waas_linux_amd64"
      sha256 "bdcf3fe349d64b0ce9de7edeb9c2f001e2ae7a8242b5703f553122cf842a4884"
    end
  end

  def install
    bin.install Dir["waas_*"].first => "waas"
  end

  test do
    system "#{bin}/waas", "version"
  end
end
