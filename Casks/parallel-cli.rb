cask "parallel-cli" do
  version "0.10.4"

  on_macos do
    on_arm do
      sha256 "45bc9b70ae024a1b149f02ed05fb72b390be84b74f0aa2096413817da1d1de8e"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-arm64.zip"
    end
    on_intel do
      sha256 "c3d3a260c69a1edc4545f2cea765138452504b0b25dcaf2ff8b7be108834cb36"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-x64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "51ac7aba3df2662f9b2402977a0dda8ca35f771f7de79844d83116c7eb4e49c9"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-arm64.zip"
    end
    on_intel do
      sha256 "2e15e7f4f554d0c87fd9ac39f611ca4d983d3a1ceb4f2d57575dc105b1b32b54"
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
