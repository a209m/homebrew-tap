class Tovmek < Formula
  desc "Fast, zero-LLM, deterministic structural diff analyzer"
  homepage "https://github.com/a209m/Tovmek"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "11c5c258269d324c8902c5dc16c11df2c7c9edffe3b3a7ec2747d0e706835941"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7e59edaa1488a29339b10a15513087e7a34e942dd4edd1df723a8b4c286c39de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4b9d1ead05fdac11d89967e9a29044aff4895e81c2ac4f1d7f4dd233d80fe8b7"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10fad3dcb6d9c4e289c5592cf31a10ef0b4a01d3afe9f55c1644b5d6d6a8092e"
    end
  end

  def install
    bin.install "tovmek"
  end

  test do
    assert_match "tovmek #{version}", shell_output("#{bin}/tovmek --version")
  end
end
