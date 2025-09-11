require_relative "../config/environment"
require_relative "../app/services/link_shortener"

LinkShortener.shorten("https://github.com/luantedesco")

puts "Seed executado com sucesso!"
