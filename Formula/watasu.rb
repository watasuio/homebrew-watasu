class Watasu < Formula
  desc "Command-line interface for Watasu"
  homepage "https://github.com/watasuio/watasu-cli"
  version "0.1.26"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.26/watasu_0.1.26_darwin_arm64.tar.gz"
      sha256 "3f690260c01fd2907332c6b4e3315ca3da2cde6386dd2c28dee521effc52aef0"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.26/watasu_0.1.26_darwin_amd64.tar.gz"
      sha256 "7dbaea6b9d027c7aa420b533c9fca0b064741ad6facaccedc7acdae52c2d1646"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.26/watasu_0.1.26_linux_arm64.tar.gz"
      sha256 "daac5de63f21955640c7a15345b89fdfd3f6306e17d40abc436d9b615bf7cdca"
    else
      url "https://github.com/watasuio/watasu-cli/releases/download/v0.1.26/watasu_0.1.26_linux_amd64.tar.gz"
      sha256 "65d163b9080a2bf0de09b1d897137459d5bd80e1d5b88630e299484631107942"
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
