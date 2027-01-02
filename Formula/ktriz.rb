class Ktriz < Formula
  desc "TRIZ as a type-safe Kotlin DSL, command-line tool"
  homepage "https://ktriz.dev"
  url "https://github.com/ktriz-lang/kTRIZ/releases/download/v0.9.0/ktriz-0.9.0.zip"
  sha256 "71b9052dce015738d3df98c27af10d114f68f7c345bcfcaed9307787524db91c"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    libexec.install Dir["*"]
    chmod 0755, libexec/"bin/ktriz"
    (bin/"ktriz").write_env_script libexec/"bin/ktriz", Language::Java.overridable_java_home_env("21")
  end

  test do
    (testpath/"a.ktriz.kts").write <<~KTS
      println("ok from ktriz")
    KTS
    assert_match "ok from ktriz", shell_output("#{bin}/ktriz run a.ktriz.kts")
  end
end
