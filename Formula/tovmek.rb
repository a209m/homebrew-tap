class Tovmek < Formula
  desc "Fast, zero-LLM, deterministic structural diff analyzer"
  homepage "https://github.com/a209m/Tovmek"
  version "0.1.2"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "d53a8133b5b42c92164b0a431d308292ad7ce58af9883c274df8d31eafdc80fd"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "31b0e9629ad3c06029c7ba7c38d97a3bdf1712b021e23ed326e27b0922792515"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4167dcad056847733e768398223051a3743e6b86705bb245afdc44ee75375ffa"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d261b8733fbfb9217ea83d8e9a9f31cfef7abe6db943b2b8dc944b7439cb34b2"
    end
  end

  def install
    bin.install "tovmek"
  end

  test do
    assert_match "tovmek #{version}", shell_output("#{bin}/tovmek --version")
  end
end
