require "sinatra/base"
require_relative "../../config/environment"
require_relative "../helpers/application_helper"

class ApplicationController < Sinatra::Base
  helpers ApplicationHelper

  set :views, File.expand_path("../../views", __FILE__)
  set :public_folder, File.expand_path("../../../public", __FILE__)

  get "/" do
    erb :"links/index"
  end

  get "/:code" do
    link = Link.find_by("code", params[:code])
    if link
      redirect link.original_url
    else
      status 404
      erb :"/not_found"
    end
  end
end
