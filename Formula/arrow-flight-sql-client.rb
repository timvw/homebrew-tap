class ArrowFlightSqlClient < Formula
  desc "Client to quer Arrow Flight SQL Servers"
  homepage "https://github.com/timvw/arrow-flight-sql-client"
  url "https://github.com/timvw/arrow-flight-sql-client/releases/download/v0.4.0/arrow-flight-sql-client-0.4.0-x86_64-apple-darwin-generic.tar.gz"
  sha256 "dc57a7ba0e7ca59cd0a393c8e52c88d61d21ae55729e07557845ce86ee1fe706"
  license "Apache-2.0"

  depends_on arch: :x86_64
  depends_on :macos

  def install
    bin.install "arrow-flight-sql-client"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arrow-flight-sql-client --version")
  end
end
