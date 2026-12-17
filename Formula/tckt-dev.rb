class TcktDev < Formula
  desc "Markdown task manager with terminal, web, and MCP interfaces"
  homepage "https://github.com/ut0s/homebrew-tckt"
  version "20261217233900"
  license "MIT"

  conflicts_with "ut0s/tckt/tckt", because: "both install the tckt command"

  on_macos do
    url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.8-dev.20261217233900/tckt-v0.1.8-macos-universal.tar.gz"
    sha256 "0513c13ec65a50d2999a69777acb90c6e06fb84ef21374282bc5a355a8125d91"
    depends_on macos: :sonoma
    depends_on "ut0s/tckt/pppp@0.1.2"
  end

  on_linux do
    on_intel do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.8-dev.20261217233900/tckt-v0.1.8-linux-x86_64-musl.tar.gz"
      sha256 "0293c2707806f14750579c1be43e9eeaaadf998028453962311af10646e00213"
    end
    on_arm do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.8-dev.20261217233900/tckt-v0.1.8-linux-aarch64-musl.tar.gz"
      sha256 "f044f19aed3afc2a9f7c29427a7991f6e08a463d77678284e082e7b757d4252a"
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
    assert_equal "tckt 0.1.8", shell_output("#{bin}/tckt --version").strip
    system bin/"tckt", "init"
    system bin/"tckt", "add", "Homebrew smoke test"
    assert_match "Homebrew smoke test", shell_output("#{bin}/tckt --json list")
  end
end
