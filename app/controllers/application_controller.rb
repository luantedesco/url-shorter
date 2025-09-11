require "sinatra/base"

require_relative "../../config/environment"
require_relative "../helpers/application_helper"

class ApplicationController < Sinatra::Base
  set :views, Proc.new { File.join(root, "../views/") }
  set :public_folder, Proc.new { File.join(root, "../public/") }

  helpers ApplicationHelper

  get "/" do
    erb :"links/index"
  end

  get "/:code" do
    link = Link.find_by_code(code: params[:code])
    if link
      redirect link.url
    else
      status 404
      erb :"links/not_found"
    end
  end
end
