class Kotachi < Formula
  desc "Whole-program linter for Kotlin that finds structural slop"
  homepage "https://github.com/PfauLabs/kotachi"
  url "https://github.com/PfauLabs/kotachi/releases/download/v0.9.2/kotachi-0.9.2.tar.gz"
  sha256 "08470700eba0f4fdbb1df42629014a66e82d41eba99bf18b07e087eb66e6a3ef"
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
