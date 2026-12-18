class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.5.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.5.1/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "2e48c6b1afbc6263abc7a33472837fae3bb69ba42dc33d268c8f89989bb28dd3"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.5.1/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "891bf5bc8cbe1b8ccb76f6b99a3a2988419c969914be511ff6ce0b0142451878"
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
