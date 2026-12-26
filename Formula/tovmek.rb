class Tovmek < Formula
  desc "Fast, zero-LLM, deterministic structural diff analyzer"
  homepage "https://github.com/a209m/Tovmek"
  version "0.2.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3d2a441d70f85ad074cff5f860e20555757ec55f28652b9c4bac54ae23720950"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f76b6e8814757494ad260ed75268b154f0b718a130984ee3e5af64e04c8632df"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "125e4770d194f7dd7dd11ff0557e3e7ee1f170f0c7c6cef7248ab40f53976401"
    else
      url "https://github.com/a209m/Tovmek/releases/download/v#{version}/tovmek-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6709e39d11995cc0c7ac59009ad708931c1f533486caf2d29e20d50f6de2b0fa"
    end
  end

  def install
    bin.install "tovmek"
  end

  test do
    assert_match "tovmek #{version}", shell_output("#{bin}/tovmek --version")
  end
end
