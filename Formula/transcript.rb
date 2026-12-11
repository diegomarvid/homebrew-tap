class Transcript < Formula
  desc "Manage Transcript recordings, tags, sharing, and meeting detection"
  homepage "https://github.com/diegomarvid/transcript-app"
  url "https://updates.transcriptprivate.com/transcript-cli-1.16.0-arm64.tar.gz"
  version "1.16.0"
  sha256 "f391c85c2c7b15204c75d13957f628edeeed96189c054e4e864e3eba5bdce0de"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "transcript-cli" => "transcript"
  end

  test do
    assert_match "CLI for the Transcript App", shell_output("#{bin}/transcript --help")
  end
end
