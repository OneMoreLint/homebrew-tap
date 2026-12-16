class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/OneMoreLint/jakiri"
  url "https://github.com/OneMoreLint/jakiri/releases/download/v0.2.0/jakiri-0.2.0.tar.gz"
  sha256 "e0ca6c3e4d68f9f4af7e2fb0fcea698919f403a59b111ddf7501a06c3c9141bf"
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
