class Ktriz < Formula
  desc "TRIZ as a type-safe Kotlin DSL, command-line tool"
  homepage "https://ktriz.dev"
  url "https://github.com/ktriz-lang/kTRIZ/releases/download/v0.6.0/ktriz-0.6.0.zip"
  sha256 "3f274a05c1679ea1c23c577ee6c7a5baea19a70bd4308a3c05a50cc08f4eb640"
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
