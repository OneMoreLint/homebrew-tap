class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.4.0/korsai-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "bbe4d24c1300168fc4aa97710fe3405eb0183770b481be2fc4f5c32d2d6a84da"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.4.0/korsai-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d11a423930a5a698f6ac1d4ba7e4813390e7d162dfc46017f6482311105225c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.4.0/korsai-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2ded3b7e866d14e834c130a032fe9887993b4fe14d82e45baf8de674ad9da6f4"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.4.0/korsai-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afb10b1dbd7b48e54f8d3482eb89e86c2583e6337bdb4e3d84f643e4f5a0544a"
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
