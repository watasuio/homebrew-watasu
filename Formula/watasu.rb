class Watasu < Formula
  desc "Command-line interface for Watasu"
  homepage "https://github.com/watasuio/watasu-cli"
  version "0.1.24"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.24/watasu_0.1.24_darwin_arm64.tar.gz"
      sha256 "0f312a5d907a05a3a9dc99801c2d6d098b3f0524a33b286a840cc28329fcb549"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.24/watasu_0.1.24_darwin_amd64.tar.gz"
      sha256 "3726a0d37f36afef3fa84be3e514eef4ea5b1fdbee3f9a69bc9b4259e09f8be3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.24/watasu_0.1.24_linux_arm64.tar.gz"
      sha256 "473e4fad106d190bb5d4ac334975ba68b0f32da1bc6139fdb4bfb0e5b2704a76"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.24/watasu_0.1.24_linux_amd64.tar.gz"
      sha256 "faff81418a99ed1d1f7069323315d4b965cb6378edfade0b4d1406a4272ed705"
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
