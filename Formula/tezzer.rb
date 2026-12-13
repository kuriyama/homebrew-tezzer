class Tezzer < Formula
  desc "Lightweight, SSH-like terminal transport with persistent sessions and automatic reconnection"
  homepage "https://github.com/kuriyama/tezzer"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.3.1/tezzer_darwin_arm64.tar.gz"
      sha256 "2565d5760b97563b79ba0c54fa3799014c592b1ed7d05266cbc02a1c6881e0a1"
    end
    on_intel do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.3.1/tezzer_darwin_amd64.tar.gz"
      sha256 "6b1c8f6d93ade9377f80de2025232423b401cc1e1faa3d83aa8aceb789847c00"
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
