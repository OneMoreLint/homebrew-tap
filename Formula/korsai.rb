class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.7.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.7.0/korsai-0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "eddafa2c4ec6aeb420879a3a657a2ebe3fd253ffca98ec318e51185226a98a5c"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.7.0/korsai-0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "9f83343a909e1bffc7a060149ffb0093927f3853d72b6c7a0a9564f8b612da53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.7.0/korsai-0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "13695cfe7847f74c8073f7d9c6013425782815cfdb7b66e85dd1eaf638451e1f"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.7.0/korsai-0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "22fa9b8da4a050ceb7e8320ce2190d619759a066285061ad094ee0e8dc600f3f"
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
