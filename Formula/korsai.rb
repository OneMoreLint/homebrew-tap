class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.11.0"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.11.0/korsai-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "f45c5969f9e7d7afa0c9c410863bf2192dbdba7acf3d02857396ce8acbf5fd7f"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.11.0/korsai-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "1666c0fade1fd78900b4e252178fe2f085bcc68e60d976866bf30d33e886e0c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.11.0/korsai-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06ab77d7e73b3b6cfdcfd3d53c4ea4a6c90b3ec5705e13f0dec9c8dd4d397c32"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.11.0/korsai-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4678f4de8fc6b25c9f707aa53a715692bb4b024d081a921337b944ad82adcfb"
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
