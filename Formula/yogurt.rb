class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.4.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.4.0/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "7006909ec175836aa646e749065ae74748d8c38d927c6f2915dce878f17e8895"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.4.0/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "2e1f4a01f3c85d87fe85d5cda1bf70ee6d9467ec72643c75a5f2e3e0f8dce520"
    end
  end

  def install
    bin.install "yogurt"
    # llama.cpp's, sherpa-onnx's, and onnxruntime's dylibs, which the binary finds at @executable_path/../libexec.
    # Not lib/: Homebrew's ggml formula owns lib/libggml*, and brew link would collide.
    libexec.install Dir["libexec/*"]
    # The native libraries' and Parakeet's license texts.
    doc.install Dir["licenses/*"]
  end

  test do
    assert_match(/\Ayogurt #{Regexp.escape(version.to_s)}( \(\d{4}-\d{2}-\d{2}\))?\z/, shell_output("#{bin}/yogurt --version").strip)
  end
end
