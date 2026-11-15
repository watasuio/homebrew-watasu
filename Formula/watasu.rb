class Watasu < Formula
  desc "Command-line interface for Watasu"
  homepage "https://github.com/watasuio/watasu-cli"
  version "0.1.22"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.22/watasu_0.1.22_darwin_arm64.tar.gz"
      sha256 "6adeab04ea2df853f426767b273a09da72e8aa4ef3c4e541280fd15882640adf"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.22/watasu_0.1.22_darwin_amd64.tar.gz"
      sha256 "4fa2969d778f435b02a3c2da8f3ec58d9fdbe1dd0c4f1562b35bcf93b77e463a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.22/watasu_0.1.22_linux_arm64.tar.gz"
      sha256 "a8177aade96d2ad76f5ad35c6e35b68c2e2da044df26e34d95cd2e05a3688ca1"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.22/watasu_0.1.22_linux_amd64.tar.gz"
      sha256 "42b76216d9d954aede609a75c16a49128b657106195f6311a95ca79e31740294"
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
