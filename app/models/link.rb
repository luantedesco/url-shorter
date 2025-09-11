class Link
  attr_accessor :id, :original_url, :code, :created_at

  def initialize(attributes = {})
    attributes = attributes.transform_keys(&:to_sym) if attributes.keys.first.is_a?(String)

    @id = attributes[:id]
    @original_url = attributes[:original_url]
    @code = attributes[:code]
    @created_at = attributes[:created_at]
  end

  def self.all
    rows = DB.execute("SELECT * FROM links ORDER BY created_at DESC")
    rows.map { |row| new(row) }
  end

  def self.find_by_code(code)
    row = DB.get_first_row("SELECT * FROM links WHERE code = ?", code)
    row ? new(row) : nil
  end

  def self.create(attributes)
    now = Time.now.to_s
    DB.execute("INSERT INTO links (original_url, code, created_at) VALUES (?, ?, ?)", attributes[:original_url], attributes[:code], now)
    id = DB.last_insert_row_id
    new(id: id, original_url: attributes[:original_url], code: attributes[:code], created_at: now)
  end
end
