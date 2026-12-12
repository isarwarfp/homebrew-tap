class Leanhop < Formula
  desc "Trace coding agent turns, token usage and corrections in an offline dashboard"
  homepage "https://github.com/isarwarfp/leanhop"
  version "0.1.0"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/isarwarfp/leanhop/releases/download/v#{version}/leanhop-aarch64-macos.tar.gz"
    sha256 "71c57dd13e712b83384966a2a5a3176c20321fc4849ae99c34fe86e05c1207b4"
  else
    url "https://github.com/isarwarfp/leanhop/archive/refs/tags/v#{version}.tar.gz"
    sha256 "1675d4bbaf8e17de84eaa0ed8171d0177bf14618f8a41a34013b3a35fd0b36e4"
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
    system bin/"leanhop", "demo", "-o", "demo.html"
    assert_match "Synthetic demo", (testpath/"demo.html").read
    (testpath/"run.jsonl").write <<~JSON
      {"type":"turn.completed","usage":{"input_tokens":60,"output_tokens":5}}
    JSON
    assert_match "65 workflow", shell_output("#{bin}/leanhop analyze --agent codex run.jsonl")
  end
end
