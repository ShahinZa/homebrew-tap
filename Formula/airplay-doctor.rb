class AirplayDoctor < Formula
  desc "Find out why HomePods and other AirPlay devices can't be reached"
  homepage "https://github.com/ShahinZa/airplay-doctor"
  url "https://github.com/ShahinZa/airplay-doctor/releases/download/v1.0.1/airplay-doctor-macos.tar.gz"
  version "1.0.1"
  sha256 "0cbaf8f43544bc0adcf4821df5b1e031d40186a0a53590e413e941719c090ee1"

  depends_on macos: :ventura

  def install
    bin.install "airplay-doctor"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airplay-doctor version")
  end
end
