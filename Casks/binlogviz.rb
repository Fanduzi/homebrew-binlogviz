cask "binlogviz" do
  version "0.48.1"

  on_macos do
    on_intel do
      sha256 "a31ef4e99fd15e4c471cdc837954067ed97d7177065162186279c6da9a449f12"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.1/binlogviz_0.48.1_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "ac6bc97dddc6b12994753494457873f49304ff0a8fd1d72abe6f6d7778dfcda9"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.1/binlogviz_0.48.1_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "d10eb39048b25a425d552144abb0e62631c7dca71a214b8ea16eeef8f72eee64"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.1/binlogviz_0.48.1_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "1a49cc461616349ad9acb30cbfa959ddd58e1383251de31142fdba2d162df252"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.48.1/binlogviz_0.48.1_linux_arm64.tar.gz",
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
