class UsersController < ApplicationController

  def new
  end

  def create
    # Create user if username is not taken
    if User.find_by({ "username" => params["username"] }) == nil
      @user = User.new
      @user["username"] = params["username"]
      @user["email"] = params["email"]
      # Change @user["password"] = params["password"] for:
      @user["password"] = BCrypt::Password.create(params["password"])
      @user.save
      redirect_to "/login"
    else
      flash["notice"] = "The username is already taken."
      redirect_to "/users/new"
    end
  end

end