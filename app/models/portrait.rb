# frozen_string_literal: true

# model for an image of a candidate's face
# == Schema Information
#
# Table name: portraits
#
#  id           :bigint           not null, primary key
#  comments     :string
#  position     :integer
#  title        :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  candidate_id :bigint           not null
#
# Indexes
#
#  index_portraits_on_candidate_id  (candidate_id)
#
# Foreign Keys
#
#  fk_rails_...  (candidate_id => candidates.id)
#
class Portrait < ApplicationRecord
  belongs_to :candidate
end
