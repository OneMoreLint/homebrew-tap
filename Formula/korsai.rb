class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.8.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.0/korsai-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1765ee4c186a9cf27af89838241a525a003bc3c29b77421b0d58ee18ad7a70a"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.0/korsai-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "c15e5a4390dd9325fc40c11c0e6c5579355daff5c9e38047a2c3c3d5ac0feb62"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.0/korsai-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e758e5dab0aaf1dc8cd6f0d3979f52f5aa28d362ff473274ddce288f27b8cbbd"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.0/korsai-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c10bf35f02c4902fd242e528ab5fdc00a7e4c774124dbdb7a0ffa3871b53095"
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
