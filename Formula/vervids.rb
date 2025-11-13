# typed: false
# frozen_string_literal: true

class Vervids < Formula
    desc "Version control for Adobe After Effects projects"
    homepage "https://github.com/ajeebtech/vervideos"
    url "https://github.com/ajeebtech/vervideos.git",
        tag:      "v0.1.0",
        revision: "80a3eb53b74ff11cc3d97503dabafe6921c37dd8"
    license "MIT"
    head "https://github.com/ajeebtech/vervideos.git", branch: "main"
  
    depends_on "go" => :build
    depends_on "docker" => :optional
  
    def install
      ENV["CGO_ENABLED"] = "0"
      
      # Get version info
      version = `git describe --tags --always --dirty 2>/dev/null || echo "dev"`.strip
      commit = `git rev-parse --short HEAD 2>/dev/null || echo "none"`.strip
      date = `date -u +"%Y-%m-%dT%H:%M:%SZ"`.strip
      
      ldflags = %W[
        -s -w
        -X main.version=#{version}
        -X main.commit=#{commit}
        -X main.date=#{date}
      ]
      
      system "go", "build", *std_go_args(ldflags: ldflags), "-o", bin/"vervids", "."
    end
  
    test do
      assert_match "vervids CLI", shell_output("#{bin}/vervids --help", 0)
    end
  end