class Yogurt < Formula
  desc "Local-first meeting copilot -- Granola's UX, your machine."
  homepage "https://github.com/jarvisrchen/yogurt-releases"
  version "4.6.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.6.0/yogurt-aarch64-apple-darwin.tar.gz"
      sha256 "470b02c0f8225840764aafb7bb837a8bab72c3768c9b1b8dc35bd4d58a9ec4da"
    else
      url "https://github.com/jarvisrchen/yogurt-releases/releases/download/v4.6.0/yogurt-x86_64-apple-darwin.tar.gz"
      sha256 "391c947fa158be28db662725bf935d5d47a3956e0062109ec3ef1eaa51bf1f63"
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
