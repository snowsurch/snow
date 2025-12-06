class CreateTagcs < ActiveRecord::Migration[7.2]
  def change
    create_table :tagcs do |t|
      t.string :name

      t.timestamps
    end
  end
end
