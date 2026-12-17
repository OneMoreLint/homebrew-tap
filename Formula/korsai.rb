class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.4"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.4/korsai-0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "3c927f9fa55c33defc83ac13e2f0629b1c93fbcbf13bb8e9224c6672f1a02b70"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.4/korsai-0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "2cdc36c5bb5a6d8651fc6e279d3029a6826194271fe3cc26f355cefe9a553314"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.4/korsai-0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4299900e45f0270a1bd6b21f28861000591f9d39eb8e0738516c76001b2f6fdf"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.4/korsai-0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c18ead7dd5db098a9e645038fe35d4d42eec2f58a49925288cc7d56c4eb6eb48"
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
