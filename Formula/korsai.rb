class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.9.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.0/korsai-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e6eea518c64b3a957c18aad64a9d6b419294237d30b988391ece0df6ea800ac"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.0/korsai-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d803a935f432ec94e2bf6090ba6011e6612f2298a18ccffa58b646a53a97bfe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.0/korsai-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2c1c22bf4c302532295eb90413e5cbf28e3729335a2590ebc9599b2e8b6d178"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.0/korsai-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3232014b62e93dbe2bc331d7695060645674ab5c3de0c6cf63e805a3e5ccc2f8"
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
