class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.3.0/korsai-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "9ebebefb32a1938a772633afffd3ad35ec79d22d4d11fa0969f9c58d6f3fe5ba"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.3.0/korsai-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2b06a0e9cded3e1e27941dc9cce034fc404670ed66298727ce5ab2aba67a4153"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.3.0/korsai-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e996640719fc9bff2ba200741b9bb21638b9e9309790c7924d1c64befbc0628e"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.3.0/korsai-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9544612cdffcb48c3711e3151f3d104a1ca7b3db019848deb6093e1a1caa6719"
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
