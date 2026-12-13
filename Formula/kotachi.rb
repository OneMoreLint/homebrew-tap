class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/OneMoreLint/kotachi"
  url "https://github.com/OneMoreLint/kotachi/releases/download/v0.1.0/kotachi-0.1.0.tar.gz"
  sha256 "b658dba16b647e6061a8e739d8057a86d59695f0920d388fe11395ccbee5bd22"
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
