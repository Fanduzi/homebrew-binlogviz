cask "binlogviz" do
  version "0.47.0"

  on_macos do
    on_intel do
      sha256 "e448bf56df371a4a1bccd75ffee1b65f82fdf2be7bb3be49019fbb50405cfc00"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.47.0/binlogviz_0.47.0_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "f45e5b663abd89774625b8d0bfea5d01e0e73d124263cc0b5aa9f146136bdceb"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.47.0/binlogviz_0.47.0_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "fcc61a4c12e273d09213a05d8191a58470eae2f88358cd9fdb1cbf87f77197f7"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.47.0/binlogviz_0.47.0_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "ca9757b8daf481d73ffe3063d560d9758e9ae79d298fef9cb257d0f9b8acce15"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.47.0/binlogviz_0.47.0_linux_arm64.tar.gz",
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
