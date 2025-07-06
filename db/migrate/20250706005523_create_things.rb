class CreateThings < ActiveRecord::Migration[7.2]
  def change
    create_table :things do |t|
      t.date :aaa
      t.time :bbb
      t.datetime :ccc

      t.timestamps
    end
  end
end
