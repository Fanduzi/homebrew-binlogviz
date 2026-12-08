cask "binlogviz" do
  version "0.44.0"

  on_macos do
    on_intel do
      sha256 "7750e698564a561bfcc763a77cd889128ab0ba8b67a675049f0ecf6c35b3b627"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.44.0/binlogviz_0.44.0_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "6078d8238e8172b3e9209b3af1ecf828d484438314277f25058a4db50ac58580"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.44.0/binlogviz_0.44.0_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "f5afc31eb93fba3c3070c434027f1c9ca10eb9e85735a9b75d3d9010d0378d8f"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.44.0/binlogviz_0.44.0_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "4d55e46132e59cea2a063778be9fcb73441aedb4acb0bd28d3e0929b788df5ab"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.44.0/binlogviz_0.44.0_linux_arm64.tar.gz",
            verified: "github.com/Fanduzi/BinlogVisualizer/"
      end
    end
  end

  name "BinlogViz"
  desc "Local CLI for MySQL ROW binlog analysis"
  homepage "https://github.com/Fanduzi/BinlogVisualizer"

  binary "binlogviz"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", staged_path/"binlogviz"]
    end
  end
end
