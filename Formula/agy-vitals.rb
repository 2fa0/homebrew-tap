class AgyVitals < Formula
  desc "Real-time macOS Notch, Desktop Panel & CLI Statusline for Google Antigravity"
  homepage "https://github.com/2fa0/agy-vitals"
  version "0.6.1"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-macos-arm64.tar.gz"
    sha256 "aae823be94b8822d03dcb296949c4bbe4f40cdbc2ab2cef3dfd6408c155f796b"
  end

  on_linux do
    on_intel do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-linux-x64.tar.gz"
      sha256 "926967d0a53b58596dffe061d2618c904a9799e45842bd1fb529353d26fbde06"
    end
    on_arm do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-linux-arm64.tar.gz"
      sha256 "52715a853a0e41c0cc5a628dd8029ac2eda603ed79a20f0c4d7730eeefeaaf45"
    end
  end

  def install
    libexec.install "agy-statusline"
    libexec.install "sidecars" if (buildpath/"sidecars").exist?
    bin.write_exec_script libexec/"agy-statusline"
  end

  def caveats
    <<~EOS
      To enable the CLI status line (and macOS Notch on macOS 13+), add to ~/.gemini/antigravity-cli/settings.json:
        {
          "statusLine": {
            "type": "command",
            "command": "#{opt_bin}/agy-statusline",
            "stack_with_default": true
          }
        }

      To also install the Antigravity 2.0 Desktop right-pane plugin:
        curl -fsSL https://raw.githubusercontent.com/2fa0/agy-vitals/main/install.sh | bash -s -- --panel-only
    EOS
  end

  test do
    assert_match "agy-statusline #{version}", shell_output("#{bin}/agy-statusline --version")
  end
end
