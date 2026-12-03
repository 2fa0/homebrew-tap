class AgyVitals < Formula
  desc "Real-time macOS Notch, Desktop Panel & CLI Statusline for Google Antigravity"
  homepage "https://github.com/2fa0/agy-vitals"
  version "0.6.0"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.0/agy-statusline-macos-arm64.tar.gz"
    sha256 "0d08041cdf58b4bb51652a302dac38cb2d9c49406b66db1efc24b62f64dc67a1"
  end

  on_linux do
    on_intel do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.0/agy-statusline-linux-x64.tar.gz"
      sha256 "8f5fd6553812b372d63b5ad2e4f7f2a98f3b6f812175c68ac5ba604321e0c6dc"
    end
    on_arm do
      url "https://github.com/2fa0/agy-vitals/releases/download/v0.6.0/agy-statusline-linux-arm64.tar.gz"
      sha256 "2fcc64c3458151eb5dd1db0844921d98a6c6f60ae2a6b1ff101a6d412faa3988"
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
