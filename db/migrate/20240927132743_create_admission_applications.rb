class CreateAdmissionApplications < ActiveRecord::Migration[7.2]
  def change
    create_table :admission_applications do |t|
      t.references :provider, null: false, foreign_key: true
      t.string :dfe_application_id
      t.string :candidate_name
      t.string :status

      t.timestamps
    end
  end
end
