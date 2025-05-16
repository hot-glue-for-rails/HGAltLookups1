class RacePerson < ApplicationRecord


  belongs_to :race
  belongs_to :person

  def to_label
    (race&.name || "") + " " + (person&.name || "")
  end
end
