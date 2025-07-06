class AddUserIdToThings < ActiveRecord::Migration[7.2]
  def change

    add_column :things, :user_id, :integer
  end
end
