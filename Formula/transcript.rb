class Transcript < Formula
  desc "Manage Transcript recordings, tags, sharing, and meeting detection"
  homepage "https://github.com/diegomarvid/transcript-app"
  url "https://updates.transcriptprivate.com/transcript-cli-1.18.0-arm64.tar.gz"
  version "1.18.0"
  sha256 "094dcab42d3f96c11ac010d30395a36b72f5958de44c5024b499c3f0a7a0b38b"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "transcript-cli" => "transcript"
  end

  test do
    assert_match "CLI for the Transcript App", shell_output("#{bin}/transcript --help")
  end
end
