class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/OneMoreLint/kotachi"
  url "https://github.com/OneMoreLint/kotachi/releases/download/v0.7.0/kotachi-0.7.0.tar.gz"
  sha256 "74ee0513507df15c2fcaa2a023ac00783908de1343463d40d3d52ced0241eabe"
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
