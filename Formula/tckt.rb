class Tckt < Formula
  desc "Markdown task manager with terminal, web, and MCP interfaces"
  homepage "https://github.com/ut0s/homebrew-tckt"
  version "0.1.6"
  license "MIT"

  on_macos do
    url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6/tckt-v0.1.6-macos-universal.tar.gz"
    sha256 "8f3fbb8c709b5c72b165bf74978bfdc12c2f5d492015777fc40cdc610802ae6d"
    depends_on macos: :sonoma
    depends_on "ut0s/tckt/pppp@0.1.2"
  end

  on_linux do
    on_intel do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6/tckt-v0.1.6-linux-x86_64-musl.tar.gz"
      sha256 "78d8ba485d145bb54302a6289033922a12980366bb6fb0d5dc17398ec42197d9"
    end
    on_arm do
      url "https://github.com/ut0s/homebrew-tckt/releases/download/v0.1.6/tckt-v0.1.6-linux-aarch64-musl.tar.gz"
      sha256 "91ab3c49762c99bea2ea56e1ad5581200637db943bc00ea02ef0dfeaaccedfb2"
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
    log_path var/"log/tckt.log"
    error_log_path var/"log/tckt.log"
  end

  def caveats
    <<~EOS
      Run tckt init in a project directory, then tckt web to open the UI.
      Optional shared server: brew services start ut0s/tckt/tckt
      Port 4317 must be free; stop other tckt services first.
      To upgrade tckt and restart the registered server:
        brew upgrade ut0s/tckt/tckt && #{OS.mac? ? "tckt service restart" : "brew services restart ut0s/tckt/tckt"}
    EOS
  end

  test do
    ENV["TCKT_DATA_DIR"] = testpath/"data"
    ENV["TCKT_CONFIG_DIR"] = testpath/"config"
    assert_match version.to_s, shell_output("#{bin}/tckt --version")
    system bin/"tckt", "init"
    system bin/"tckt", "add", "Homebrew smoke test"
    assert_match "Homebrew smoke test", shell_output("#{bin}/tckt --json list")
  end
end
