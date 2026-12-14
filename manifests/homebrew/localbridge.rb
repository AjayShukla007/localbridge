class Localbridge < Formula
  desc "Share local folders over Cloudflare tunnels with Quick-PIN"
  homepage "https://localbridge.theneritic.com"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.2/localbridge-core-darwin-arm64"
      sha256 "f44ad172c9c9ab39e5aa77d1b92cb1b3fb522583b464b0ceb65a8126b47c8b8f"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.2/localbridge-core-darwin-amd64"
      sha256 "931c8b6b4d58e3b4a6a6251116bab61a85297924498cf08596c2c5db22ef6722"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.2/localbridge-core-linux-arm64"
      sha256 "c0be19c69edb0c292f4e9c59af67930c009d5d90467b6f6ec75a812fc1ed70a5"
    end
    on_intel do
      url "https://github.com/AjayShukla007/localbridge/releases/download/v2.8.2/localbridge-core-linux-amd64"
      sha256 "1117804c7f80c606b8c58025fe0a06b8c19c75564c10afdc45089199f820ee36"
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
