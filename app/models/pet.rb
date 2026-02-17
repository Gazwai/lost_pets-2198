class Pet < ApplicationRecord
  validates :address, presence: true
  validates :found_on, presence: true
  SPECIES = ["bird", "cat", "dog", "hamster", "lizard", "crocodile"]
  validates :species, inclusion: { in: SPECIES }

  def days_ago
    (Date.today - found_on).to_i
  end
end
