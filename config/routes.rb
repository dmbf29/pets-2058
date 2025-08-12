Rails.application.routes.draw do
  # see all pets on the "home" page ()
  root to: 'pets#index'

  # add a pet into the lost and found
  # two steps: one action for the form / one action to create the instance
  get '/pets/new', to: 'pets#new', as: :new_pet
  post '/pets', to: 'pets#create', as: :pets
  # remove a pet when returned to owner
  # see one pet
  get '/pets/:id', to: 'pets#show', as: :pet
end
