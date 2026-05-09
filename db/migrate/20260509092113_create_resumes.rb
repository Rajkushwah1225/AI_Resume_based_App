class CreateResumes < ActiveRecord::Migration[8.0]
  def change
    create_table :resumes do |t|
      t.references :user, null: false, foreign_key: true
      t.text :extracted_text
      t.float :match_score

      t.timestamps
    end
  end
end
