class Kubespark < Formula
  desc "Native Kubernetes desktop client with incident DVR and FinOps"
  homepage "https://anuragambuj.github.io/kubespark/"
  version "0.1.3-alpha.1"
  license "MIT"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-arm64.tar.gz"
      sha256 "48c2d4fcb5e87e7d4349c006ff3fdfddfb049c39a78ec5c1d78bb956ea82c9e9"
    else
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-x86_64.tar.gz"
      sha256 "80679442875c0e4c44cbfe75d5a5054dbd5493ed2baa21e085de4fbb3f3ef6db"
    end
  end

  def install
    bin.install "bin/kubespark"
    share.install "share/applications", "share/icons"
  end

  def caveats
    <<~EOS
      On Linux, install the desktop runtime libraries for KubeSpark:
        sudo apt-get install -y libxcb1 libxkbcommon-x11-0 libvulkan1 libwayland-client0 libfontconfig1 libssl3
    EOS
  end

  test do
    assert_predicate bin/"kubespark", :executable?
    assert_predicate share/"applications/com.kubespark.KubeSpark.desktop", :exist?
  end
end