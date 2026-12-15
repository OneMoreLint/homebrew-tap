class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.8.3"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.3/korsai-0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "bea2464333e2fee17dcc2a8b51436689bec99056ab4f65d5c37c0bea3da08dcb"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.3/korsai-0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "7e43310e3a10d3ebaa4b5b74a1365a0d6f6298c689d66001bc3ace0c0922a33a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.3/korsai-0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f03076c3969277866efd9e1dbfe680ac2644f200905cc6e60f71a77e3048f4f"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.3/korsai-0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5866f8ac7b08c1b2a64fbea935a47a12051dc2f039ba336b6236d27cdba268d9"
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
