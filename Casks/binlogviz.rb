cask "binlogviz" do
  version "0.45.0"

  on_macos do
    on_intel do
      sha256 "e76b92453351bef772a86199936e54451fe5b8d375c52b67a5c300f106fed283"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.45.0/binlogviz_0.45.0_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "b8d0499a5e862914e6ab1fd8b4fad7e3dc86a6606b8285230f219d59301bb239"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.45.0/binlogviz_0.45.0_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "a8821d4e658ee89523b3c4ff97f8c8ee1228c4ece11848b46c962a261bc0653a"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.45.0/binlogviz_0.45.0_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "f2d11f8b0a9b63d8dbbab2b979466d2ec1dc7e7bf73b2e7023a07a4028d3174c"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.45.0/binlogviz_0.45.0_linux_arm64.tar.gz",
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
