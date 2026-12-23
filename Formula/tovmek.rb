class Tovmek < Formula
  desc "Fast, zero-LLM, deterministic structural diff analyzer"
  homepage "https://github.com/a209m/Tovmek"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "365b4241a75a8165346b4b30cfebc35b359df7be9f1ac7766a18109011189751"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "38152357bc783c8ba520e18c1586678d4877fd4b9550f8cc3e8dfdffba07f3cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3200107a2f1d6fae252df02516d6e3b31508e0f2c94877332509c34a0f67f8f4"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0c010119749fdf4bbbefe7c74fba7689b0f170f4763dcb463099d78671da38e"
    end
  end

  def install
    bin.install "tovmek"
  end

  test do
    assert_match "tovmek #{version}", shell_output("#{bin}/tovmek --version")
  end
end
