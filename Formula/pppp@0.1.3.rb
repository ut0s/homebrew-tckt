class PpppAT013 < Formula
  desc "PipoPapo audio CLI for tckt"
  homepage "https://github.com/ut0s/homebrew-pipopapo"
  url "https://github.com/ut0s/homebrew-pipopapo/releases/download/v0.1.3/pppp-v0.1.3-macos-universal.tar.gz"
  version "0.1.3"
  sha256 "b16f3374f69d7f9111f9b42c7d641eaad59474645939a722dcb2723fdaea7319"

  keg_only :versioned_formula

  depends_on macos: :ventura

  def install
    bin.install "pppp"
    pkgshare.install "licenses", "README.txt"
  end

  test do
    assert_equal "pppp 0.1.3", shell_output("#{bin}/pppp --version").strip
  end
end
