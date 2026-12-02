class AxiomGate < Formula
  desc "Proof-carrying AI agent tool firewall and MCP server in pure Rust"
  homepage "https://axiom-gate-site.weight-space-engineering.workers.dev"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.1/axiom-gate-macos-aarch64.tar.gz"
      sha256 "5728b56abbad7cbfba46ddb7e750ffac80033917090e39c66f90f8054c385e5c"
    else
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.1/axiom-gate-macos-x86_64.tar.gz"
      sha256 "cca52998439a6b688d2ec5334b61c6fef54a49ce2ad0a95b80c288b246878aba"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.1/axiom-gate-linux-x86_64.tar.gz"
      sha256 "088f1ef2feb581ddc9d842c6bd47e130d673218ea51e304d2a00c0e2eb44b236"
    else
      odie "Prebuilt Linux binaries are currently published for x86_64 only; build from source with: cargo build --release -p axiom-gate-cli"
    end
  end

  def install
    bin.install "axiom-gate"
  end

  test do
    assert_match "axiom-gate 0.1.1", shell_output("#{bin}/axiom-gate --version")
  end
end
