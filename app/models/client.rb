class Client < ApplicationRecord
  belongs_to :user

  has_many :notes, dependent: :destroy
  has_many :client_tags, dependent: :destroy
  has_many :tags, through: :client_tags

  enum :status, { lead: 0, active: 1, archived: 2 }

  validates :name, presence: true
end
