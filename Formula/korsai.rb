class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.9.1"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.1/korsai-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "116421acbef157f55bc9f7e17701901934eb3cb3bb45bc371fd29a303d98b58e"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.1/korsai-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "974dd93f5b7068c3d2f31f45d7bcafe8f07f5a9df50b094c7d9e4ff6906855a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.1/korsai-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ab19520b6b223f3937b9440467a327d1d27809c8aa03933008481fdf8bdff75"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.1/korsai-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c2905fc9e29b152a289f6a05020eddaadaf2369a0526322f2483e4ec76c276c"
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
