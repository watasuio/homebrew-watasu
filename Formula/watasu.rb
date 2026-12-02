class Watasu < Formula
  desc "Command-line interface for Watasu"
  homepage "https://github.com/watasuio/watasu-cli"
  version "0.1.25"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.25/watasu_0.1.25_darwin_arm64.tar.gz"
      sha256 "9bae2a0c267f0a59923fac81d186f1ace5c2e9b899b1b7674bfbe48ba2bb109e"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.25/watasu_0.1.25_darwin_amd64.tar.gz"
      sha256 "b810fffc9058a8609de3967cc525035b94fe6e39b247a2a6e2d372b1aefec5ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.25/watasu_0.1.25_linux_arm64.tar.gz"
      sha256 "798616edfc28206c6e36a633c0818cf28bbeca7050a2007ce2d527f3f58a1114"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.25/watasu_0.1.25_linux_amd64.tar.gz"
      sha256 "9cf361da2ea34ba7ef343b0f8712863bedf156d9e1ed6fd2461e8d1a19ff7ef2"
    end
  end

  def install
    bin.install "watasu"
  end

  test do
    output = shell_output("#{bin}/watasu --help")
    assert_match "Watasu", output
  end
end
