cask "binlogviz" do
  version "0.46.0"

  on_macos do
    on_intel do
      sha256 "914b74e02e69bcfa3dafb1a736b737c77c734f71d5028c4662c492fa1aee947f"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.46.0/binlogviz_0.46.0_darwin_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      sha256 "db8b3da4969f83a876507276f6a8bacb79412276f42ef32bebcbc8fb7af4f696"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.46.0/binlogviz_0.46.0_darwin_arm64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
  end

  on_linux do
    on_intel do
      sha256 "a4395699ce08e4bb24ca97237572cb4c511383e0413cf9e2a7c2a5fb37d4934d"
      url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.46.0/binlogviz_0.46.0_linux_amd64.tar.gz",
          verified: "github.com/Fanduzi/BinlogVisualizer/"
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        sha256 "6272ac0c46d405ad6a4fdd93fdeeab685655e160a7bb1a9944db1fabd130b5fd"
        url "https://github.com/Fanduzi/BinlogVisualizer/releases/download/v0.46.0/binlogviz_0.46.0_linux_arm64.tar.gz",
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
