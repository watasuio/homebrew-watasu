class Watasu < Formula
  desc "Command-line interface for Watasu"
  homepage "https://github.com/watasuio/watasu-cli"
  version "0.1.27"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.27/watasu_0.1.27_darwin_arm64.tar.gz"
      sha256 "bf620c7f4dc9338f2cb6d1db601f9cf9794b1b2940a0231434504d2b3b02e642"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.27/watasu_0.1.27_darwin_amd64.tar.gz"
      sha256 "4d940eab4518bc43e99c3b76a82450464b47464b89833812298fd94a53936019"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.27/watasu_0.1.27_linux_arm64.tar.gz"
      sha256 "9c49b0cbdd9b9baa80d630183d648f8f7cefe8e44d5c59ae6173fceb47aa980a"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.27/watasu_0.1.27_linux_amd64.tar.gz"
      sha256 "7a7c53e1a1bc79900a14011960df5bab1271a55c2a7859dac6d4cd34470df4a6"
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
