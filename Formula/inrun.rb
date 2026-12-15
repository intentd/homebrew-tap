class Inrun < Formula
  desc "Declarative Runtime for Kubernetes Operators"
  homepage "https://github.com/intentd/inrun"
  version "0.2.0"
  license "Apache 2.0"
  on_macos do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_darwin_arm64.tar.gz"
      sha256 "3272bac7d06aec398596b1a85cffb8c482eabbfb7d83a09879f13858b73dd824"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_darwin_amd64.tar.gz"
      sha256 "23621eea774f9b6f699d6533f287c896d72beae89baf760009fd83e8f9c4d0d0"
    end
  end
  on_linux do
    on_arm do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_linux_arm64.tar.gz"
      sha256 "b4c36bacf21622af79699bf1491e49887c79792c49023db170dd004e01ea566c"
    end
    on_intel do
      url    "https://github.com/intentd/inrun/releases/download/v0.2.0/inrun_linux_amd64.tar.gz"
      sha256 "35ef0e76e0925e3fea79ac7d86eefb899e19612d9abb5e7c4751dc1d5ad02e4e"
    end
  end
  def install
    bin.install "inrun"
  end
  test do
    system "#{bin}/inrun", "version"
  end
end
