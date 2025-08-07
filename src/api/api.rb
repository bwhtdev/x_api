=begin
API for X DOT COM
=end

require 'ferrum'

class API
  @@browser = Ferrum::Browser.new

  def initialize(user_data)
    #@username = user_data.username
    #@password = user_data.password
    @auth_token = user_data.auth_token
  end

  def get_posts
    page = @@browser.create_page

    page.cookies.set(name: "auth_token", value: @auth_token, domain: "x.com")
    page.go_to "https://x.com/home"
    sleep 5
    #page.screenshot(path: "screenshot.png")

    # Get posts from timeline
    posts = []

    post_elements = page.css "article[data-testid='tweet']"
    post_elements.each do |post_element|
      post_name = post_element.at_css("div[data-testid='User-Name'] span span").text
      post_username = post_element.at_css("div[data-testid='User-Name'] > div:nth-child(2) > div > div > a > div > span").text
      #post_text = post_element.at_css("div[data-testid='tweetText'] span").text
      #posts.push(post_element.text)
      posts.push({
        name: post_name,
        username: post_username
      })
    end

=begin
    # Login
    page.go_to "https://x.com/login"
    sleep 3

    # Type in username
    username_input = page.at_css "input[autocomplete='username']"
    if username_input.nil?
      puts "Username input not found"
      return
    end
    username_input.focus.type(@username, :Enter)

    sleep 3
    page.screenshot(path: "screenshot.png")

    # Type in password
    password_input = page.at_css "input[type='password']"
    if password_input.nil?
      puts "Password input not found"
      return
    end
    password_input.focus.type(@password, :Enter)
=end


    @@browser.quit

    return posts
  end
end
