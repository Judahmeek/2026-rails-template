# frozen_string_literal: true

# Model representing a job candidate
# == Schema Information
#
# Table name: candidates
#
#  id          :bigint           not null, primary key
#  comments    :string
#  linkedin    :string
#  name        :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  business_id :bigint           not null
#
# Indexes
#
#  index_candidates_on_business_id  (business_id)
#
# Foreign Keys
#
#  fk_rails_...  (business_id => businesses.id)
#
class Candidate < ApplicationRecord
  belongs_to :business

  has_many :portraits, dependent: :destroy
end
