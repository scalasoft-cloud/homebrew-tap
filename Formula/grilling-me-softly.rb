class GrillingMeSoftly < Formula
  desc "Share a Claude Code grilling session with colleagues, live"
  homepage "https://github.com/scalasoft-cloud/grilling-me-softly"
  url "https://github.com/scalasoft-cloud/grilling-me-softly/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "fc2a42e014f3eb6bbbdf211553cb0ab8b6b9cf5477fa834135e9b494ad02110c"
  license "MIT"
  head "https://github.com/scalasoft-cloud/grilling-me-softly.git", branch: "main"

  depends_on "cloudflared" # for --tunnel
  depends_on "node" # >= 24, runs the TypeScript directly

  def install
    libexec.install "src", "public", "package.json"
    {
      "grilling-me-softly"          => "server.ts",
      "grilling-me-softly-hook"     => "hook.ts",
      "grilling-me-softly-ask-hook" => "ask-hook.ts",
    }.each do |name, file|
      (bin/name).write <<~SH
        #!/bin/bash
        exec "#{formula_opt_bin("node")}/node" "#{libexec}/src/#{file}" "$@"
      SH
    end
  end

  test do
    assert_match "--project", shell_output("#{bin}/grilling-me-softly --help")
  end
end
