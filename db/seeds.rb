puts "Cleaning out the DB..."
Pet.destroy_all

puts "Creating pets...."
21.times do
  Pet.create!(
    name: Faker::FunnyName.name,
    species: Pet::SPECIES.sample,
    address: Faker::Address.street_address,
    found_on: Date.today - rand(1..10)
  )
end
puts "... created #{Pet.count} pets."
