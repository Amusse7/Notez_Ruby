class Note < ApplicationRecord
  belongs_to :client

    enum :note_type, { call: 0, meeting: 1, email: 2, other: 3 }

  validates :content, presence: true

  scope :recent_first, -> { order(created_at: :desc) }
end
