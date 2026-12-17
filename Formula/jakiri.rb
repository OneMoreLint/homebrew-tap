class Jakiri < Formula
  desc "Whole-program linter for Java that finds structural slop"
  homepage "https://github.com/PfauLabs/jakiri"
  url "https://github.com/PfauLabs/jakiri/releases/download/v0.5.0/jakiri-0.5.0.tar.gz"
  sha256 "9d3fc7ba8f32c7880c792d13963503fc11c321dbded644b6a1639d05121b9384"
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
