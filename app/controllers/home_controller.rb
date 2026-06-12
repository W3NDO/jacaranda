class HomeController < ApplicationController
  before_action :authenticate_user!

  def index
    @subcriptions = Subscription.all
    @podcasts = Podcast.all
  end
end
