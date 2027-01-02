class Tovmek < Formula
  desc "Fast, zero-LLM, deterministic structural diff analyzer"
  homepage "https://github.com/a209m/Tovmek"
  version "0.4.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2cd0b1668b2b020682144e04920fa5aa1c0009262dc063d0fc3e89a24e1f90f8"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ecf4564b26ee61dc7cf89c6167f3e3a5ceef7cc2bf49b739e863338b8eec7415"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e807214db92b48ff2ad9552259d2cf0bceb4a9292fe5061f0b13c09f4c1e850c"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e965b9b7e1ffc7ef2ae462e85fa051cd03b1cd1117a17b1c434eb9d3e1269699"
    end
  end

  def install
    bin.install "tovmek"
  end

  test do
    assert_match "tovmek #{version}", shell_output("#{bin}/tovmek --version")
  end
end
