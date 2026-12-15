class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.8.2"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.2/korsai-0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "548789aa1042b05d486139c339e6c05258fdf1104946e6ac9e24a5b41faf5201"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.2/korsai-0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "caef34f522d05ba2d3bbb58aa8bf0163beee7dd5a9b95abd4495bfa19b1b0009"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.2/korsai-0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4191f174722eb5fea285e4a5846b441dd3f79dd830b18d6efa11ad65f29094fa"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.8.2/korsai-0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75dfd1b7504e8ed796bfd1ac268ca12130baac413c2d0251a72626c7f229f01a"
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
