class Race < ApplicationRecord
  has_many :race_person
  has_many :people, through: :race_person
end
