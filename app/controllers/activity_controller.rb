class ActivityController < ApplicationController
  def index
    # All notes for this user, across all clients, newest first
    @notes = Note
      .joins(:client)
      .where(clients: { user_id: current_user.id })
      .includes(:client)
      .order(created_at: :desc)
  end
end
