class Localbridge < Formula
  desc "Share local folders over Cloudflare tunnels with Quick-PIN"
  homepage "https://localbridge.theneritic.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.1/localbridge-core-darwin-arm64"
      sha256 "b9a6701cc812bf6f49b31cb9af609cb4e87bebc35d38826614bb16a0938a3a59"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.1/localbridge-core-darwin-amd64"
      sha256 "86302dad0b652ec6deee4cba672b2efb554622978a4c5fe518878c564f6f716d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.1/localbridge-core-linux-arm64"
      sha256 "21d4566a7d22dbbce0790ee5cfde1e659c6a47844f136e00b8822cfbb1db3bbf"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.1/localbridge-core-linux-amd64"
      sha256 "7e8bcd0038fc948fdc2f7f93cb611a28b32e53068dde8c808af406ab2b02286c"
    end
  end

  def install
    bin.install Dir["localbridge-core-*"].first => "localbridge"
    bin.install_symlink "localbridge" => "lb"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/localbridge version")
  end
end
