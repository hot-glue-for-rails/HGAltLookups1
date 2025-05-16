class Race < ApplicationRecord
  has_many :race_people, dependent: :destroy
  has_many :people, through: :race_people
end
