class Alchemi < Formula
  desc "Review AI-generated code and verify repairs locally"
  homepage "https://alchemi.sh/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/amiriteorg/alchemi/releases/download/v#{version}/alchemi-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "3a5219238b79e6611e1609fafd36d1b0cbd9af15fd44e8201d0be79c49efeb7e"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/amiriteorg/alchemi/releases/download/v#{version}/alchemi-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "00d1cc082ce1d1576c7c25725f0b8d7e36147c221b0dcc621f8df4273661477c"

    depends_on arch: :x86_64
  end

  def install
    bin.install "alchemi"
  end

  test do
    assert_equal "alchemi-cli #{version}", shell_output("#{bin}/alchemi --version").strip

    (testpath/"example.js").write "export function run() { debugger; return 2; }\n"
    findings = JSON.parse(shell_output("#{bin}/alchemi scan .", 1))
    assert_equal "alchemi.quality.debugger", findings.fetch(0).fetch("ruleId")
  end
end
