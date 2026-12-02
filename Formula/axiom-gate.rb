class AxiomGate < Formula
  desc "Proof-carrying AI agent tool firewall and MCP server in pure Rust"
  homepage "https://axiom-gate.dev"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.0/axiom-gate-macos-aarch64.tar.gz"
      sha256 "f1a7efe7cbce503a1d4d2d135acffecc3e6094f6344e938a50385345a0a6cfcb"
    else
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.0/axiom-gate-macos-x86_64.tar.gz"
      sha256 "67d3b57ac1309ad3f9bbd9609faee3cc41735c7fcc297164bbaf60d831041695"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Impius-Lab/axiom-gate/releases/download/v0.1.0/axiom-gate-linux-x86_64.tar.gz"
      sha256 "8860212ef1df0a36125b75f6d64c87e85d280eb6d389590970bc6e38fcd89acd"
    end
  end

  def install
    bin.install "axiom-gate"
  end

  test do
    assert_match "axiom-gate 0.1.0", shell_output("#{bin}/axiom-gate --version")
  end
end
