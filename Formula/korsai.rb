class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.6.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.6.0/korsai-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f7a360631ec4dbf2595c06283152900dafe180558e3fe65f6c0ee57737384d95"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.6.0/korsai-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "671ebc7d5c4c09445262ddcc5ffe27bc01449999d82024fd2d993dade19ca3b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.6.0/korsai-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "caf1c7dfd2a1bf12319405b80d71829a23ed6e973887c8d184fcd06e2971c68a"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.6.0/korsai-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec670af2c166e1b77b40736b6ea615ef2cb5a1573300c5088512ba32033ed8f0"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/korsai"
    bin.install_symlink libexec/"bin/korsai" => "cargo-korsai"
  end

  test do
    assert_match "korsai #{version}", shell_output("#{bin}/korsai --version")
    assert_match "korsai #{version}", shell_output("#{bin}/cargo-korsai korsai --version")
  end
end
