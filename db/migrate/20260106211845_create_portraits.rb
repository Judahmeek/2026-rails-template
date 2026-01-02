# frozen_string_literal: true

class CreatePortraits < ActiveRecord::Migration[8.1]
  def change
    create_table :portraits do |t|
      t.string :title
      t.references :candidate, null: false, foreign_key: true
      t.string :comments
      t.integer :position

      t.timestamps
    end
  end
end
