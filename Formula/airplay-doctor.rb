class AirplayDoctor < Formula
  desc "Find out why HomePods and other AirPlay devices can't be reached"
  homepage "https://github.com/ShahinZa/airplay-doctor"
  url "https://github.com/ShahinZa/airplay-doctor/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "c67908704c806beee06da5588efdba1eca972ab718cc3bd5251eb574adfcdcc1"
  license "MIT"
  head "https://github.com/ShahinZa/airplay-doctor.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    ENV["AIRPLAY_DOCTOR_HOME"] = testpath
    assert_match version.to_s, shell_output("#{bin}/airplay-doctor version")
    system bin/"airplay-doctor", "add", "Kitchen", "192.168.1.20"
    assert_match "Kitchen", shell_output("#{bin}/airplay-doctor list")
    assert_path_exists testpath/"devices.json"
  end
end
