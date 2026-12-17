class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.5"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.5/korsai-0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "5437e51b183ef8ff2e574698c069d20be67eb7863f413ea4cb6d2a0505077d8e"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.5/korsai-0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "fd09d65e0cac2d1b314ecde553ada8398b37abe35c2a37b9a01aa3b6b5dc064e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.5/korsai-0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "551308ef8dc77635d4ba6612818d7370c4b18b845412f373e618f5b0546b2cc9"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.5/korsai-0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d78d2d95d2fffae3e8e47dbe9945d9cec6e0e4f5355dc81afd61c1f7c7e222f"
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
