class Kubespark < Formula
  desc "Native Kubernetes desktop client with incident DVR and FinOps"
  homepage "https://anuragambuj.github.io/kubespark/"
  version "0.1.2-alpha.1"
  license "MIT"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-arm64.tar.gz"
      sha256 "2f731a5df3afd03f0c6fa620ce0078c86f527b4165fd16fba04fc9ccb0ed6995"
    else
      url "https://github.com/AnuragAmbuj/kubespark/releases/download/v#{version}/KubeSpark-#{version}-linux-x86_64.tar.gz"
      sha256 "14225effa5b3b961ff6172bad3d532c7c8385b23eaf98bd2dbcbef9cdffb2a21"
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