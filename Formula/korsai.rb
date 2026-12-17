class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.9"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.9/korsai-0.9.9-aarch64-apple-darwin.tar.gz"
      sha256 "b2d6c4e6ab6fde603aa56717a26a5aa1f29b8500b6f6300104cd34c79fe4d7ad"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.9/korsai-0.9.9-x86_64-apple-darwin.tar.gz"
      sha256 "b9b7d865df97b867f83e3059e246f2aa04299ada7efff94cf6defd48c13ec04b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.9/korsai-0.9.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f48c1d8a2d23c029ee8dacc0e82768a8f77081b5d2d5fd681922c0a39519d72f"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.9/korsai-0.9.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c500b3a27f020f0a8ab6cf3483a4167815d850173ac76db53c6e7dd04d87cd1a"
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
