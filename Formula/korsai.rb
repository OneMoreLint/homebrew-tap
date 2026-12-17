class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.7"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.7/korsai-0.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "fbda826bdd0d8d42bb99705c857937827210b865b9beb13c3ea45b46e425e132"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.7/korsai-0.9.7-x86_64-apple-darwin.tar.gz"
      sha256 "8cf49cae752e66548080ef1026fff315785b3652364d7c978ff1c1500a9bd4c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.7/korsai-0.9.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16442c9216d0da8e6b3df1d47df84087d75a79b12ab8cbb40cf406bd0b66ba5e"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.7/korsai-0.9.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0616c6972b7187a1fc69235a3f672e189062e99d73a7a52e5006ce1eaee4890f"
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
