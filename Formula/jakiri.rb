class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/OneMoreLint/jakiri"
  url "https://github.com/OneMoreLint/jakiri/releases/download/v0.1.2/jakiri-0.1.2.tar.gz"
  sha256 "5b12771a56580fcec928a24ee797fc03fdebdba1e72ab3faa7b5a59158ec0d89"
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
