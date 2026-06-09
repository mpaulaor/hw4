class PlacesController < ApplicationController

  def index
    @places = Place.all
  end

  def show
    @place = Place.find_by({ "id" => params["id"] })
    #Show only the user's entries for this place
    @entries = Entry.where({ "place_id" => @place["id"], "user_id" => session["user_id"] })
  end

  def new
  end

  def create
    @place = Place.new
    @place["name"] = params["name"]
  
    if params["name"] == "" || params["name"] == nil
      flash["notice"] = "Place name can't be empty."
      redirect_to "/places/new"
    elsif Place.find_by({ "name" => params["name"] }) != nil
      flash["notice"] = "Place already exists."
     redirect_to "/places/new"
    else
      @place.save
      redirect_to "/places"
    end
  end

end