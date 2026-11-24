class Tezzer < Formula
  desc "Lightweight, SSH-like terminal transport with persistent sessions and automatic reconnection"
  homepage "https://github.com/kuriyama/tezzer"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.3.0/tezzer_darwin_arm64.tar.gz"
      sha256 "ad5d77edf0ecfbb25f02068b9e8edfe99c6bff1a17ee0e7b2463a0e0ac88e3aa"
    end
    on_intel do
      url "https://github.com/kuriyama/tezzer/releases/download/v0.3.0/tezzer_darwin_amd64.tar.gz"
      sha256 "bcc859c009e9e865548c7b854d20155e6c39e73e05122579cc2422388ffe1f15"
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
