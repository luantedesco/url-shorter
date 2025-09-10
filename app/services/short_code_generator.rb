require "securerandom"

class ShortCodeGenerator
  DEFAULT_LENGTH = 6

  def self.generate(length = DEFAULT_LENGTH)
    SecureRandom.alphanumeric(length)
  end
end
