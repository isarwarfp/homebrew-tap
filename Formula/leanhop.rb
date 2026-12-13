class Leanhop < Formula
  desc "Review coding iterations, token use and changes against delivered code"
  homepage "https://github.com/isarwarfp/leanhop"
  version "0.2.0"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/isarwarfp/leanhop/releases/download/v#{version}/leanhop-aarch64-macos.tar.gz"
    sha256 "e47c8e461e49cc6185982ef01e5b982e68a42b122d2ede3093162cd7f99df8e6"
  else
    url "https://github.com/isarwarfp/leanhop/archive/refs/tags/v#{version}.tar.gz"
    sha256 "a9249361d2ce8c3d9394ef3bd4d59f44773c255b2a5a1b735798f22d8b78290e"
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "leanhop"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leanhop --version")
    system bin/"leanhop", "report", "--demo", "-o", "demo.html"
    assert_match "Synthetic demo", (testpath/"demo.html").read
    assert_match "leading zeros", shell_output("#{bin}/leanhop assist --demo < /dev/null")
    prompt = "Export suppliers as JSON only."
    assert_equal prompt, pipe_output("#{bin}/leanhop assist --demo --format prompt", prompt, 0)
  end
end
