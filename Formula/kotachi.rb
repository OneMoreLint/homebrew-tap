class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/OneMoreLint/kotachi"
  url "https://github.com/OneMoreLint/kotachi/releases/download/v0.3.1/kotachi-0.3.1.tar.gz"
  sha256 "2262c1444ad87c9fa38fd1c5c88d94113c11fd0a08d663485d71179e596d5f4d"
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
