class EntriesController < ApplicationController

  def new
  end

  def create
    @entry = Entry.new
    @entry["title"] = params["title"]
    @entry["description"] = params["description"]
    @entry["occurred_on"] = params["occurred_on"]
    @entry["place_id"] = params["place_id"]
    #Before saving: assign entry to the user logged in
    @entry["user_id"] = session["user_id"]
    #Attach if user selected a file (optional)
    if params["uploaded_image"] != nil && params["uploaded_image"] != ""
      @entry.uploaded_image.attach(params["uploaded_image"])
    end
    @entry.save
    redirect_to "/places/#{@entry["place_id"]}"
  end

end