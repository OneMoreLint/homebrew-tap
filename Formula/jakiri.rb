class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/OneMoreLint/jakiri"
  url "https://github.com/OneMoreLint/jakiri/releases/download/v0.1.0/jakiri-0.1.0.tar.gz"
  sha256 "693ebd84adaa8d37334c3c8eae0aca21df29f59200e0d14e6adefb538283dd97"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install Dir["*"]
    (bin/"jakiri").write_env_script libexec/"bin/jakiri", JAKIRI_JAVA_HOME: Language::Java.java_home
  end

  test do
    assert_equal "jakiri #{version}", shell_output("#{bin}/jakiri --version").strip
    assert_match "path is not an existing directory", shell_output("#{bin}/jakiri no-such-command 2>&1", 2)
  end
end
