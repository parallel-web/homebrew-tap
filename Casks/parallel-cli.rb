cask "parallel-cli" do
  version "0.11.4"

  on_macos do
    on_arm do
      sha256 "35f2aa79ee15425dc8ee1a6a44a4d2817df172b346765b44a30480cb0aa47ca8"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-arm64.zip"
    end
    on_intel do
      sha256 "e8d00fb116c3d6b7cb74d4e8fa2e5b95496a5377ae0d91823749d732d75a6cf4"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-x64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "616870d240f642a401c65a2a4e0794773d86c4be7bc895db2bc4b551cfb9aa17"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-arm64.zip"
    end
    on_intel do
      sha256 "24309aa405c85355e0aab10338c2890c888f6eff4847298119993fb25d7e7b4a"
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
