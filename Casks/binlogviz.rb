cask "binlogviz" do
  version "0.48.0"

  on_macos do
    on_intel do
      sha256 "1b5f49fdba3cef04721d62456cbe6e37268e6267d6d87fea7a227f45a0c281a0"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.0/binlogviz_0.48.0_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "5070b5496f980911731c3cb66b6c11a7c208f851e6253e4e748f0ea5738315a3"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.0/binlogviz_0.48.0_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "c892b0b6d019f99cbe8d6add2b418ba42b357cbe6434a1661c1cd72b789e5dd6"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.0/binlogviz_0.48.0_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "7ccbee58f2d39ca3c19423b8876d80efd8f6614101273aee84084c5244ba8bce"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.0/binlogviz_0.48.0_linux_arm64.tar.gz",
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
