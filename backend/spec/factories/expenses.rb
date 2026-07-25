FactoryBot.define do
  factory :expense do
    description { "MyString" }
    amount { "9.99" }
    expense_date { Date.today }
    category
  end
end
