require_relative "code_generator"
require_relative "../models/link"

class LinkShortener
  def self.shorten(original_url, custom_url)
    if custom_url && !custom_url.empty?
      return [nil, "A URL personalizada ja existe"] if Link.find_by("code", custom_url)
      code = custom_url
    else
      code = CodeGenerator.generate
    end

    new_link = Link.create(original_url: original_url, code: code)
    [new_link, nil]
  end
end
