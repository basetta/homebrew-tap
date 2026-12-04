class PrShepherd < Formula
  desc "Stateful local PR review shepherd with TUI and human-gated GitHub reviews"
  homepage "https://github.com/basetta/pr-shepherd"
  url "https://github.com/basetta/pr-shepherd/releases/download/v0.9.0/pr-shepherd-0.9.0.tgz"
  sha256 "2afa6b3235987bea44c6c1ce6fb769d42e35913d9c95da7cc0e524cd9d6238fa"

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
