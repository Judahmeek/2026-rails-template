# frozen_string_literal: true

class CreateBusinesses < ActiveRecord::Migration[8.1]
  def change
    create_table :businesses do |t|
      t.string :name
      t.boolean :active, default: true, null: false

      t.timestamps
    end
  end
end
