class Movie < ApplicationRecord
  def self.upcoming
    Movie.where("released_on < ?", Date.today)
  end

  def flop?
    total_gross.blank? || total_gross < 250000000
  end
end
