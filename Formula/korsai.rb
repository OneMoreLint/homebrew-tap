class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.8.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.1/korsai-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "2fd1260c0c6b6e7cfc2912428507f3c2c3866702f89842c65aa97d21a9e663ee"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.1/korsai-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "4bddb7faee4a86e384e7b118ec7c57c4747b677dac3953c0e48f616dfe001e68"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.1/korsai-0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45d3b4f615534f0c06f1b1b34e6748eb40f846c08449ec03995b2be408feba76"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.1/korsai-0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ddf4d3c6a5600fb2534f21eeeb87efcfbffa953cb4c9ef3c3305314192d5edb"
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
