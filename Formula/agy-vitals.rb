class AgyVitals < Formula
  desc "Real-time macOS Notch, Desktop Panel & CLI Statusline for Google Antigravity"
  homepage "https://github.com/2fa0/agy-vitals"
  version "0.6.1"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-macos-arm64.tar.gz"
    sha256 "975d86f9af303feeb5dd15a748985e688df92c456e379600f03675638bdd35bb"
  end

  on_linux do
    on_intel do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-linux-x64.tar.gz"
      sha256 "c2be1f7324a7ce39c6dbc9b60c0dfb8a1a7eb7f68161d6decfa0f1fcf7da6e7c"
    end
    on_arm do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.1/agy-statusline-linux-arm64.tar.gz"
      sha256 "6427dbd8d183f7e6daaab6970c2402e8df2f7fb93dfe028df4dc9f5a2836f1f6"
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
