class Blink < Formula
  desc "Local-first plain-text outliner, notebook, and structured Markdown CLI"
  homepage "https://github.com/noodlemind/blink"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/noodlemind/blink/releases/download/v0.13.0/blink-macos-arm64"
      sha256 "54c6701a2765fe2b58aa6d3c12cb6d9c8f8be7f14e8ebf8527a472665bc9d4f1"
    end

    on_intel do
      url "https://github.com/noodlemind/blink/releases/download/v0.13.0/blink-macos-x86_64"
      sha256 "10388fea480aeaa22ce8e32638f096c0f9e5ab37c3e6d00b1c97787d09e3ac29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/noodlemind/blink/releases/download/v0.13.0/blink-linux-x86_64"
      sha256 "f4486175ec377b8614cd67f69a5b86b949202216ba29af2367851eb1e3b9dba1"
    end
  end

  def install
    asset = if OS.mac? && Hardware::CPU.arm?
      "blink-macos-arm64"
    elsif OS.mac?
      "blink-macos-x86_64"
    else
      "blink-linux-x86_64"
    end
    bin.install asset => "blink"
  end

  test do
    ENV["BLINK_HOME"] = testpath/"blink-home"
    ENV["BLINK_CACHE_DIR"] = testpath/"blink-cache"
    assert_match "blink #{version}", shell_output("#{bin}/blink --version")
    shell_output("#{bin}/blink ++ \"homebrew test note\"")
    assert_match "homebrew test note", shell_output("#{bin}/blink search homebrew")
  end
end
