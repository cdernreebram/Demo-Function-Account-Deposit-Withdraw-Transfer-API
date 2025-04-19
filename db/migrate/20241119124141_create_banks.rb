class CreateBanks < ActiveRecord::Migration[7.2]
  def change
    create_table :banks do |t|
      t.string :name
      t.float :total_balance

      t.timestamps
    end
  end
end
