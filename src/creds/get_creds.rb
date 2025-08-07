=begin
Gets credentials from the config.json file
=end

require 'json'

class GetCreds
  def initialize(config_file="config.json")
    config_path = config_file
    file = File.open config_path
    data = JSON.load file

    @username = data["username"]
    @password = data["password"]
    @auth_token = data["auth_token"]

    file.close
  end

  def username
    @username
  end
  def password
    @password
  end
  def auth_token
    @auth_token
  end
end
