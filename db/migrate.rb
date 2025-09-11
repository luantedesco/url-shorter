Dir[File.join(__dir__, "migrate", "*.rb")].sort.each do |file|
  require file
end

CreateLinks.up

puts "Migrations executadas com sucesso!"
