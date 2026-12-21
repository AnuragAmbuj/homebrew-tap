class Symbiote < Formula
  desc "Agentic terminal workspace with persistent daemon and manifest/v1 protocol"
  homepage "https://anuragambuj.github.io/Symbiote/"
  version "0.3.0"
  license "MIT"

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AnuragAmbuj/Symbiote/releases/download/v#{version}/symbiote-#{version}-linux-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01ca86f1510644dca4a56102ee5337e9d54f1c320e8200f73958b8c7e853a300"
    else
      url "https://github.com/AnuragAmbuj/Symbiote/releases/download/v#{version}/symbiote-#{version}-linux-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1b9ed14360b0b5f61c76b6feeb53bd6bcf1172ddcfc7f94efd122c497ab9244"
    end
  end

  def install
    bin.install "bin/sym-ui", "bin/symd", "bin/sym"
    pkgshare.install "share/applications", "share/icons"
  end

  def caveats
    <<~EOS
      On Linux, ensure desktop runtime libraries are installed for sym-ui:
        sudo apt install libfontconfig1 libfreetype6 libxkbcommon0 libxkbcommon-x11-0 \
          libwayland-client0 libxcb1 libxcb-render0 libxcb-shape0 libxcb-xfixes0 \
          libx11-6 libx11-xcb1 libvulkan1 mesa-vulkan-drivers
    EOS
  end

  test do
    assert_match "manifest", shell_output("#{bin}/sym commands --json")
  end
end
