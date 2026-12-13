class Korsai < Formula
  desc "Deterministic Rust linter against AI slop via rustc_driver"
  homepage "https://github.com/OneMoreLint/korsai"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]
  preserve_rpath

  on_macos do
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.2.0/korsai-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "57ae626d63365af600484fd4be44b6aefeffa52b8a61c8aca77a4bdda54b35c8"
    end
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.2.0/korsai-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "69000b56911bacb32e9c3a0d932a792b3b32ae0c639734704aa672eb9c44c82b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.2.0/korsai-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a07a55af147bc76ede3e3018cc75265ace549f854d89b016872a1cfe058acef9"
    end
    on_arm do
      url "https://github.com/OneMoreLint/korsai/releases/download/v0.2.0/korsai-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f424e2452b40d817a264c33276da6ca9f9b56b95ac9b9a321321b09e4aacaf9"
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
