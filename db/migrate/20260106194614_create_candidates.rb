# frozen_string_literal: true

class CreateCandidates < ActiveRecord::Migration[8.1]
  def change
    create_table :candidates do |t|
      t.references :business, null: false, foreign_key: true
      t.string :name
      t.string :comments
      t.string :linkedin

      t.timestamps
    end
  end
end
