require "sqlite3"

class CreateLinks
  DB_PATH = "db/database.sqlite3".freeze

  def self.db
    SQLite3::Database.new(DB_PATH)
  end

  def self.up
    db.execute <<-SQL
      CREATE TABLE IF NOT EXISTS links (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        original_url TEXT NOT NULL,
        short_code TEXT NOT NULL UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      )
      SQL
  end

  def self.down
    db.execute "DROP TABLE IF EXISTS links"
  end
end
