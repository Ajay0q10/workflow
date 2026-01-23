class CreateWorkItems < ActiveRecord::Migration[8.1]
  def change
    create_table :work_items do |t|
      t.string :title
      t.string :status
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
