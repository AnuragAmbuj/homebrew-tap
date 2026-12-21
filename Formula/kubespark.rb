class Kubespark < Formula
  desc "Native Kubernetes desktop client with incident DVR and FinOps"
  homepage "https://anuragambuj.github.io/kubespark/"
  version "0.1.1-alpha.1"
  license "MIT"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-arm64.tar.gz"
      sha256 "32859bb87ed4174c92a1119e667a9a51d089bc5cf5787dbd468805af405680a5"
    else
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-x86_64.tar.gz"
      sha256 "7793ba56bf51d41c26b5dee19ad9e7fc524a048d028d6184b05fa402e3afd7d0"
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