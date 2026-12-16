class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/PfauLabs/korsai"
  version "0.9.3"
  license "MIT"
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.3/korsai-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "9b330c7aaf98e709e1a749da5ab167b5af92f33037ffdae37dac05d257bd20cc"
    end
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.3/korsai-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "c329b7bebd26b329f9570a3a7dee6aa44e24757f46907b515049f6c52a55ad2b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.3/korsai-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06f767e0e1948ea314c2e9580274eff26838d2ebed34719472eddab16b2fb053"
    end
    on_arm do
      url "https://github.com/PfauLabs/korsai/releases/download/v0.9.3/korsai-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4ac531830a111d1b950ebce42f0005bfeb2318d0f9ad14d3de021057ec46930"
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
