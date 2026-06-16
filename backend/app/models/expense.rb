class Expense < ApplicationRecord
  belongs_to :category, optional: true

  # Bonus - To Validate that the date is not in the future
  validate :date_cannot_be_in_the_future

  private

  def date_cannot_be_in_the_future
    if date.present? && date > Date.current
      errors.add(:date, "cannot be in the future. You can't track money you haven't spent yet!")
    end
  end
end