class Vaegis < Formula
  desc "Air-gapped read-only security CLI & TUI for SAST, Deps/SBOM, IaC, MCP Shield, >100GB Log Forensics, and SSH Fleet"
  homepage "https://v-aegis.com"
  url "https://github.com/vantbhp/vaegis/archive/refs/tags/v1.1.3.tar.gz"
  sha256 "86c46b7600de3f14000748354338fd02d210713d87f13ea2fed94a97f8b794fd"
  license "Apache-2.0"
  head "https://github.com/vantbhp/vaegis.git", branch: "main"

  depends_on "rust" => :build

  def install
    if Hardware::CPU.arm? || OS.linux?
      system "cargo", "install", "--locked", "--features", "onnx-runtime", *std_cargo_args(path: "crates/vaegis-lite")
    else
      system "cargo", "install", "--locked", "--no-default-features", *std_cargo_args(path: "crates/vaegis-lite")
    end
  end

  def caveats
    <<~EOS
      VAegis Community CLI (`vaegis`) runs 100% air-gapped (NET TX: 0 B) in read-only mode.
      Optional open-weight models (Apache-2.0 / MIT, MODELS ONLY — ZERO DATASETS):
        • LLM (4B Looped GGUF): https://huggingface.co/vantbhp/VAegis-4B-Looped
        • AI Guard (ONNX INT8): https://huggingface.co/vantbhp/VAegis-Guard-Enterprise-NonCN-ONNX

      Quick check:
        vaegis demo
        vaegis doctor --plan
        vaegis scan /path/to/repo --deps --iac --mcp --fail-on high
        vaegis mcp
        vaegis audit verify
        vaegis inspect --ssh vaegis-ro@your-vps
        vaegis fleet import-ssh && vaegis fleet inspect
        vaegis log analyze /var/log/nginx/access.log.1.gz --triage --auto-llm
        vaegis chat --auto-llm
        vaegis llm start && vaegis bench --guard --llm
        vaegis watch --emit-systemd
    EOS
  end

  test do
    output = shell_output("#{bin}/vaegis --version")
    assert_match "vaegis", output.downcase
    doctor_json = shell_output("#{bin}/vaegis doctor --json")
    assert_match "pickle_ban_cve_2026_15976", doctor_json
  end
end
