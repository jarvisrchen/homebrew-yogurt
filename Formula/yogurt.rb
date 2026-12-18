class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.5.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.5.0/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "8d6942f2924d43fcaa8bd0e03bbbef7126df356aee146c8272b6a43d08bac389"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.5.0/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "cbfc247aef3fe567427ad8b9bfb449a6446ec477045117e17741bab7471cae67"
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
