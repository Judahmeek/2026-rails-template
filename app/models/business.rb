# frozen_string_literal: true

# Model representing a business entity
# == Schema Information
#
# Table name: businesses
#
#  id         :bigint           not null, primary key
#  active     :boolean          default(TRUE), not null
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Business < ApplicationRecord
  # scopes
  has_many :candidates, dependent: :destroy
  has_and_belongs_to_many :users # rubocop:disable Rails/HasAndBelongsToMany
end
