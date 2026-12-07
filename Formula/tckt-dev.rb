class TcktDev < Formula
  desc "Markdown task manager with terminal, web, and MCP interfaces"
  homepage "https://github.com/ut0s/homebrew-tckt"
  version "20261207162558"
  license "MIT"

  conflicts_with "ut0s/tckt/tckt", because: "both install the tckt command"

  on_macos do
    url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6-dev.20261207162558/tckt-v0.1.6-macos-universal.tar.gz"
    sha256 "1fc5290f8f31480af8df6505080c4e9eeecf4f9c89367f0a9ff650734ee0963b"
    depends_on macos: :sonoma
    depends_on "ut0s/tckt/pppp@0.1.2"
  end

  on_linux do
    on_intel do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6-dev.20261207162558/tckt-v0.1.6-linux-x86_64-musl.tar.gz"
      sha256 "56a484d29b25f3ca68ff9575719aaaf75e2350bd375bd23c4e2b53bb7793d0b5"
    end
    on_arm do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6-dev.20261207162558/tckt-v0.1.6-linux-aarch64-musl.tar.gz"
      sha256 "c2d49a1af6d543bf6a59105af89eb06b798e406309e510d07451d2f9d2a5e405"
    end
  end

  def install
    if OS.mac?
      libexec.install "tckt"
      pppp_bin = Formula["ut0s/tckt/pppp@0.1.2"].opt_bin
      (bin/"tckt").write_env_script libexec/"tckt", PATH: "#{pppp_bin}:$PATH"
      return
    end

    bin.install "tckt"
  end

  service do
    run [opt_bin/"tckt", "service", "run"]
    keep_alive true
    working_dir HOMEBREW_PREFIX/"var"
    log_path var/"log/tckt-dev.log"
    error_log_path var/"log/tckt-dev.log"
  end

  def caveats
    <<~EOS
      Run tckt init in a project directory, then tckt web to open the UI.
      Optional shared server: brew services start ut0s/tckt/tckt@dev
      Port 4317 must be free; stop other tckt services first.
      To upgrade tckt and restart the registered server:
        brew upgrade ut0s/tckt/tckt@dev && #{OS.mac? ? "tckt service restart" : "brew services restart ut0s/tckt/tckt@dev"}
    EOS
  end

  test do
    ENV["TCKT_DATA_DIR"] = testpath/"data"
    ENV["TCKT_CONFIG_DIR"] = testpath/"config"
    assert_equal "tckt 0.1.6", shell_output("#{bin}/tckt --version").strip
    system bin/"tckt", "init"
    system bin/"tckt", "add", "Homebrew smoke test"
    assert_match "Homebrew smoke test", shell_output("#{bin}/tckt --json list")
  end
end
