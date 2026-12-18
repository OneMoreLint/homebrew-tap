class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.10.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.10.0/korsai-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f94646229d5ef5198a1c45dbee7c706908c08bcec9fb4aa9517c391e1b7187d"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.10.0/korsai-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "b69842d2684b849150c09ec9cb453ce48e5964070f9c86f775ce708c0c341be4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.10.0/korsai-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3e1176189baf3c6857aa75725ee99e861199846f0ba944aadcdeb3cc0ec0322"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.10.0/korsai-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d2bafb13a98bb6a1708e28b10ddb850e7183f31a8a64e9325c48147e7d4d79a"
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
