class Expense < ApplicationRecord
  belongs_to :category

  validate :expense_date_cannot_be_in_the_future

  private

  def expense_date_cannot_be_in_the_future
    return if expense_date.blank?

    if expense_date > Date.current
      errors.add(:expense_date, "cannot be in the future")
    end
  end
end
