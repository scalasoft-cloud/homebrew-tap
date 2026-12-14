class GrillingMeSoftly < Formula
  desc "Share a Claude Code grilling session with colleagues, live"
  homepage "https://github.com/scalasoft-cloud/grilling-me-softly"
  url "https://github.com/scalasoft-cloud/grilling-me-softly/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2f57b5b2d0848436c82cb4fde9920eee4f465a98019890f377c1c611792354fa"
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
