class CreateDfEApplications < ActiveRecord::Migration[7.2]
  def change
    create_table :dfe_applications do |t|
      t.references :provider, null: false, foreign_key: true
      t.string :dfe_application_id, null: false
      t.json :data

      t.timestamps
    end

    add_index :dfe_applications, :dfe_application_id, unique: true
  end
end
