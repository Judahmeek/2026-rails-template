# frozen_string_literal: true

# User model integrated with Rodauth for authentication.
# == Schema Information
#
# Table name: users
#
#  id            :bigint           not null, primary key
#  email         :citext           not null
#  first_name    :string
#  last_name     :string
#  password_hash :string
#  status        :integer          default(1), not null
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#
# Indexes
#
#  index_users_on_email  (email) UNIQUE WHERE (status = ANY (ARRAY[1, 2]))
#
class User < ApplicationRecord
  include Rodauth::Rails.model

  enum :status, { unverified: 1, verified: 2, closed: 3 }

  # scopes
  has_and_belongs_to_many :businesses # rubocop:disable Rails/HasAndBelongsToMany
end
