require_relative "url_normalizer"
require_relative "short_code_generator"
require_relative "../models/link"

class LinkShortener
  def self.shorten(original_url)
    normalized_url = UrlNormalizer.normalize(original_url)
    return [nil, "Invalid URL"] unless normalized_url

    existing_link = Link.find_by_code(normalized_url)
    return [existing_link, nil] if existing_link

    code = ShortCodeGenerator.generate
    new_link = Link.create(original_url: normalized_url, code: code)
    [new_link, nil]
  end
end