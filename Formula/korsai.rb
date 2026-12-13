class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.1.0/korsai-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "aba39b98751f975af6b3de9032b01dc3ab892564e74af44eb64c2fbf5f32974c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.1.0/korsai-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d60beef93f3caeecdb6e341bce0c38416944c0097b86a12e5eb86adb458c88dd"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.1.0/korsai-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75be15fa5060f12a8111ffac5c0300ed68ce6ed46426c2612116e98ee7d00ef0"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/korsai"
  end

  test do
    assert_match "korsai #{version}", shell_output("#{bin}/korsai --version")
  end
end
