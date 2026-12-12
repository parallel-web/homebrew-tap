cask "parallel-cli" do
  version "1.1.0"

  on_macos do
    on_arm do
      sha256 "86e589bb7622fb8e2a65ca7c91af0920f4b68985c2a6062ce8e0200d4d4c1cd8"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-arm64.zip"
    end
    on_intel do
      sha256 "4723623891d7fa97ee7ec3f208cc4c206def883acf44c35a9f2816bc7127b244"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-darwin-x64.zip"
    end
  end
  on_linux do
    on_arm do
      sha256 "7609a680f1e2ef1f9704b7bd96857a83064adcae29d6b04116f0b594c5938da1"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-arm64.zip"
    end
    on_intel do
      sha256 "3039865755503b516873e297d2893f43aac1c718489f6d5844709685f0ecbe9f"
      url "https://github.com/parallel-web/parallel-web-tools/releases/download/v#{version}/parallel-cli-linux-x64.zip"
    end
  end

  name "Parallel CLI"
  desc "CLI for the Parallel API - search, extract, research, and enrich data"
  homepage "https://github.com/parallel-web/parallel-web-tools"

  binary "parallel-cli/parallel-cli"

  preflight_steps do
    # Strip quarantine — binary is not notarized (same approach as kreuzberg, etc.)
    on_macos do
      run "/usr/bin/xattr",
          args:           ["-dr", "com.apple.quarantine", "{{staged_path}}/parallel-cli"],
          base:           :staged_path,
          writable_paths: ["staged_path"],
          network_access: false
    end
  end

  zap trash: "~/.parallel-cli"
end
