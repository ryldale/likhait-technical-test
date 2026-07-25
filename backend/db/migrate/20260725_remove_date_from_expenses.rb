class RemoveDateFromExpenses < ActiveRecord::Migration[7.2]
  def change
    remove_column :expenses, :date
  end
end
