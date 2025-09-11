require "uri"

class UrlNormalizer
  def self.normalize(url)
    uri = URI.parse(url)
    return nil unless uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS)

    uri.normalize.to_s
  rescue URI::InvalidURIError
    nil
  end
end
