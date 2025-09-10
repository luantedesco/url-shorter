require "bundler/setup"
Bundler.require

DB = SQLite3::Database.new("db/database.sqlite3")
DB.results_as_hash = true

Dir[File.join(File.dirname(__FILE__), "../app/**/*.rb")].each { |file| require file }
