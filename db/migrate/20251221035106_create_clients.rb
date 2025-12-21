class CreateClients < ActiveRecord::Migration[8.0]
  def change
    create_table :clients do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :company
      t.string :email
      t.string :phone
      t.integer :status

      t.timestamps
    end
  end
end
