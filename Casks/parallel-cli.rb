cask "parallel-cli" do
  version "1.0.0"

  on_macos do
    on_arm do
      sha256 "eab013fc73da0c8a14f2f8e9669c35c740ba9bc0408d949b4c3135500ceb0b4f"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-arm64.zip"
    end
    on_intel do
      sha256 "60067f592ecd8665fc56eb65ba6efa766504ea1911f27a819f058a3c4f5210c5"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-x64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "22df2bcfd3b70df3daeabd3cdbb11f57ec94baf68a2d891eb06fa482acae9d99"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-arm64.zip"
    end
    on_intel do
      sha256 "3fe13fa51fc82b99d2120ee92a7c55f96a3f979f533a3e17e2d3e4f28006697c"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-x64.zip"
    end
  end

  name "Parallel CLI"
  desc "CLI for the Parallel API - search, extract, research, and enrich data"
  homepage "https://github.com/parallel-web/parallel-web-tools"

  binary "parallel-cli/parallel-cli"

  preflight do
    # Strip quarantine — binary is not notarized (same approach as kreuzberg, etc.)
    if OS.mac?
      system_command "/usr/bin/xattr",
                     args: ["-dr", "com.apple.quarantine", "#{staged_path}/parallel-cli"]
    end
  end

  zap trash: "~/.parallel-cli"
end
