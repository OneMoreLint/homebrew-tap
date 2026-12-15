class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/OneMoreLint/kotachi"
  url "https://github.com/OneMoreLint/kotachi/releases/download/v0.6.0/kotachi-0.6.0.tar.gz"
  sha256 "fe2a7b3b5b2fe9a409226ec49cb4b8b7827e43f0bc9e282ad275055d24f7e9ff"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]
    (bin/"kotachi").write_env_script libexec/"bin/kotachi", KOTACHI_JAVA_HOME: Language::Java.java_home
  end

  test do
    assert_equal "kotachi #{version}", shell_output("#{bin}/kotachi --version").strip
    assert_match "unknown command or path", shell_output("#{bin}/kotachi no-such-command 2>&1", 2)
  end
end
