class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.8"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.8/korsai-0.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "1f9705dbf391192c75223323e84b0c16dbe1cac656ca387a6f3994d47363bde0"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.8/korsai-0.9.8-x86_64-apple-darwin.tar.gz"
      sha256 "3b9807a3302b8a45ec166753966f3d3013bdbf42699b750e5025aa135de449ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.8/korsai-0.9.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f8ca088a1967916996caa232a7f1009fa6944d5c3f789b39545c8a80cdbf3ae9"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.8/korsai-0.9.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f53f59b905bc25607b45136632c514c51afd4e445448075485054c6a0cf9c54"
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
