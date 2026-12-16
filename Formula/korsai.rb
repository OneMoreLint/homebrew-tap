class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.9.2"
  license "MIT"
  preserve_rpath

  on_macos do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.2/korsai-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "1f0a4fbb962c5679ad3214f66f01f44ca4edcc53665ad3bfeb7e1ab8e141742e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.2/korsai-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b992d420f439c70e0429358f64cf42c6d8eb343706ae6526e2d4698bb9b5d3e0"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.9.2/korsai-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5d38a5c6216edb277eb11877995e3692defefa6a20fda96c758df472ecd53ae"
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
