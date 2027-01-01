class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.6.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.6.1/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "4bf60c30ae581a66925e6d5c868bb2c4d741863cae1c4e9b1b98117565c1b350"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.6.1/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "a744c1c09f2a8e132cc618cfc0293963540879c47c4083ee7f10996cedb74c7d"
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
