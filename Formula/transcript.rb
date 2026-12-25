class Transcript < Formula
  desc "Manage Transcript recordings, tags, sharing, and meeting detection"
  homepage "https://github.com/diegomarvid/transcript-app"
  url "https://updates.transcriptprivate.com/transcript-cli-1.17.0-arm64.tar.gz"
  version "1.17.0"
  sha256 "1030ce242b187e0fbcc2fe4846dbe7af6539520efe9ca6b1ddc0f87c46d016c2"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "transcript-cli" => "transcript"
  end

  test do
    assert_match "CLI for the Transcript App", shell_output("#{bin}/transcript --help")
  end
end
