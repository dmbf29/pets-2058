class PetsController < ApplicationController
  # '/' or '/pets'
  def index
    @pets = Pet.all
  end

  # '/pets/10'
  def show
    @pet = Pet.find(params[:id])
  end

  # '/pets/new'
  def new
    # this is for the form
    @pet = Pet.new
  end

  # i cant get here from a url, i have to submit a form (post)
  def create
    @pet = Pet.new(pet_params)
    if @pet.save
      redirect_to pet_path(@pet)
    else
      render 'new', status: :unprocessable_entity
    end
  end

  private

  def pet_params
    params.require(:pet).permit(:name, :species, :address, :found_on)
  end

end
