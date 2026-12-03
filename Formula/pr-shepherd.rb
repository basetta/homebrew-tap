class PrShepherd < Formula
  desc "Stateful local PR review shepherd with TUI and human-gated GitHub reviews"
  homepage "https://github.com/basetta/pr-shepherd"
  url "https://github.com/basetta/pr-shepherd/releases/download/v0.4.0/pr-shepherd-0.4.0.tgz"
  sha256 "b6385764cdd277b8c24b4432e771e931ef25b3a4ce50eb9cba4103cd1143f1c3"

  depends_on "gh"
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    (bin/"pr-shepherd").write_env_script libexec/"bin/pr-shepherd",
      PATH: "#{Formula["node"].opt_bin}:$PATH"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pr-shepherd --version")
    assert_match "pr-shepherd", shell_output("#{bin}/pr-shepherd --help")
  end
end
