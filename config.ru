require_relative "./config/environment"
require_relative "./app/controllers/application_controller"
require_relative "./app/controllers/links_controller"

run Rack::URLMap.new({
  "/" => ApplicationController,
  "/links" => LinksController,
})
