class PrShepherd < Formula
  desc "Stateful local PR review shepherd with TUI and human-gated GitHub reviews"
  homepage "https://github.com/basetta/pr-shepherd"
  url "https://github.com/basetta/pr-shepherd/releases/download/v0.14.1/pr-shepherd-0.14.1.tgz"
  sha256 "ff55429d9ae1f16b29b1ba6b05ef0c31b08ce4289a673499fc17782715de70b0"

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
