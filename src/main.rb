=begin
Reverse Engineered API for X DOT COM
=end

require 'sinatra/base'
require_relative "creds/get_creds"
require_relative "api/api"

class Server < Sinatra::Base
  set :default_content_type, 'application/json'

  set :bind, '0.0.0.0'
  set :port, 8888

  @@api = API.new GetCreds.new

  get '/' do
    "Hello World!"
  end
  
  get '/posts' do
    { posts: @@api.get_posts }.to_json
  end
end

Server.run!
