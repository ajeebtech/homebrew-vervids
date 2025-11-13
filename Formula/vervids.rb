# typed: false
# frozen_string_literal: true

class Vervids < Formula
  desc "Version control for Adobe After Effects projects"
  homepage "https://github.com/ajeebtech/vervideos"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/ajeebtech/vervideos/releases/download/v0.1.0/vervideos_Darwin_x86_64.tar.gz"
      sha256 "8e8767db4538f065a59a5929d52aec87436b710bd28284b95d6c4d0eaededd9b"

      def install
        bin.install "vervids"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/ajeebtech/vervideos/releases/download/v0.1.0/vervideos_Darwin_arm64.tar.gz"
      sha256 "90be6a67ae8a44e359733df35074b1f4aee64840bdcddfb7639a62f055fa7ee2"

      def install
        bin.install "vervids"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/ajeebtech/vervideos/releases/download/v0.1.0/vervideos_Linux_x86_64.tar.gz"
      sha256 "32f6ad10eb1748e0bd42efd47069cd2efd607df78720da6ee198e41dd381f7d5"

      def install
        bin.install "vervids"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/ajeebtech/vervideos/releases/download/v0.1.0/vervideos_Linux_arm64.tar.gz"
      sha256 "c2f23c5c6c1f1f3115138ba8b7a35ae161a2338195bc55745f86536534809b21"

      def install
        bin.install "vervids"
      end
    end
  end

  test do
    system "#{bin}/vervids", "version"
  end
end