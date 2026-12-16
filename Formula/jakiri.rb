class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/OneMoreLint/jakiri"
  url "https://github.com/OneMoreLint/jakiri/releases/download/v0.1.1/jakiri-0.1.1.tar.gz"
  sha256 "0a6858561965b937e33a40fb75fe2b03a0b34afdb7444f7b3f54b7865de7a990"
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
