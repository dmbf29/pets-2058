class Pet < ApplicationRecord
  # associations
  # validations
  validates :address, presence: true
  validates :found_on, presence: true
  SPECIES = ['dog', 'snake', 'horse', 'cat', 'bear', 'fish']
  validates :species, inclusion: { in: SPECIES }
end
#  Pet::SPECIES
