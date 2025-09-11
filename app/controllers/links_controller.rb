require_relative "application_controller"
require_relative "../services/link_shortener"

class LinksController < ApplicationController
  get "/" do
    @links = Link.all
    erb :"links/index"
  end

  post "/" do
    _link, error = LinkShortener.shorten(params[:original_url], params[:custom_url])
    if error
      status 422
      @error = error
      @links = Link.all
      erb :"links/index"
    else
      redirect "/"
    end
  end
end
