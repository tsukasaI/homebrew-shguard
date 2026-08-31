class Shguard < Formula
  desc "PreToolUse hook that blocks dangerous shell commands for AI coding agents"
  homepage "https://github.com/tsukasaI/shguard"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tsukasaI/shguard/releases/download/v0.6.1/shguard-aarch64-apple-darwin"
      sha256 "33b38d40b4c42dc378ff30b5b3e7a151f25e56b3ff1618becb14ab9fde99d028"
    else
      url "https://github.com/tsukasaI/shguard/releases/download/v0.6.1/shguard-x86_64-apple-darwin"
      sha256 "c22bddfed8c1b459d0fbecb8b86a5c646ad321f91c7f891570ce4c3ded9e31dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tsukasaI/shguard/releases/download/v0.6.1/shguard-aarch64-unknown-linux-gnu"
      sha256 "f04c65397e0b7efa7802a49b7d0b843c11a3b59447830037b6be98f83594d53d"
    else
      url "https://github.com/tsukasaI/shguard/releases/download/v0.6.1/shguard-x86_64-unknown-linux-gnu"
      sha256 "73804931f29b678ed0da4c34691ba62f0299430b718a687765c18ca73ee803b7"
    end
  end

  def install
    bin.install Dir["shguard-*"].first => "shguard"
  end

  test do
    assert_match "shguard #{version}", shell_output("#{bin}/shguard --version")
  end
end
