class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.6"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.6/korsai-0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "30a2ac5eea1e27a102105f32d0bc84cacfb0d95ba097f49b79b493cd405f4fbc"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.6/korsai-0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "df7a4eff1926a56639f0d7a7c6ff8fa7261838d540c2adff5dbf865a904fc58f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.6/korsai-0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f4683ab1dd091e16c6e407650c0f20bc964610cd0562d6b9afabd40f41f38f1"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.6/korsai-0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db432cd108b9c0237ac37f27117192aab5ff85177ea30663c4c26243eb48be42"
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
