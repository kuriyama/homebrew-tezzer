class Tezzer < Formula
  desc "Lightweight, SSH-like terminal transport with persistent sessions and automatic reconnection"
  homepage "https://github.com/kuriyama/tezzer"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.2.3/tezzer_darwin_arm64.tar.gz"
      sha256 "2d368f3d9249fdd27ba9838ca4b5243354ce8c6c1652ddee58874b56e6bbc296"
    end
    on_intel do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.2.3/tezzer_darwin_amd64.tar.gz"
      sha256 "8bf8bb3364c553099d69da99b64c1e83656e158ebdcfb757aad3ee135220280b"
    end
  end

  def install
    bin.install "tezzer"
    bin.install "tezzerd"
    bin.install "tezzer-ssh"
  end

  test do
    system "#{bin}/tezzer", "-h"
  end
end
