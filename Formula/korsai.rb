class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.5.0/korsai-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "d307e8aa01be99878d6193919816cf0917e7e03c3e2d52e01863135112f252d3"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.5.0/korsai-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "3e6594b20ba15dc437d5df42f9646c809e75bc98c02a363612891cbe4b736db7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.5.0/korsai-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bdf3b0b074d53e3b8332bb8e2ee132246daebd13b688d141bba2441afd9e04b"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.5.0/korsai-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "900b461a252dd996c105728702f76203e1f61994aa5f21b6c120bae0ad362b8c"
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
