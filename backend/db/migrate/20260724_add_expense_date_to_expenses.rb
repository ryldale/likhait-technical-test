class AddExpenseDateToExpenses < ActiveRecord::Migration[7.2]
  def up
    add_column :expenses, :expense_date, :date
    Expense.update_all(expense_date: Date.today)
    change_column :expenses, :expense_date, :date, null: false
  end

  def down
    remove_column :expenses, :expense_date
  end
end
