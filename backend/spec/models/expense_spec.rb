require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  it "is valid with a description, amount, category, and expense_date" do
    expense = Expense.new(
      description: "Lunch",
      amount: 12.50,
      category: category,
      expense_date: Date.today
    )

    expect(expense).to be_valid
  end

  it "is invalid without a category" do
    expense = Expense.new(
      description: "Lunch",
      amount: 12.50,
      category: nil,
      expense_date: Date.today
    )

    expect(expense).not_to be_valid
  end

  it "is valid with today's date" do
    expense = Expense.new(
      description: "Lunch",
      amount: 12.50,
      category: category,
      expense_date: Date.current
    )

    expect(expense).to be_valid
  end

  it "is invalid with a future date" do
    expense = Expense.new(
      description: "Lunch",
      amount: 12.50,
      category: category,
      expense_date: Date.current + 1.day
    )

    expect(expense).not_to be_valid
    expect(expense.errors[:expense_date]).to include("cannot be in the future")
  end

  it "is valid with a past date" do
    expense = Expense.new(
      description: "Lunch",
      amount: 12.50,
      category: category,
      expense_date: Date.current - 1.day
    )

    expect(expense).to be_valid
  end
end
