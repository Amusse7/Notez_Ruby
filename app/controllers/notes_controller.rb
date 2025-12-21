class NotesController < ApplicationController
  before_action :set_client
  before_action :set_note, only: [ :edit, :update, :destroy ]

  def create
    @note = @client.notes.build(note_params)

    if @note.save
      redirect_to @client, notice: "Note was successfully created."
    else
      # Show errors on the client page
      @notes = @client.notes.recent_first
      render "clients/show", status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @note.update(note_params)
      redirect_to @client, notice: "Note was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @note.destroy
    redirect_to @client, notice: "Note was successfully deleted."
  end

  private

  def set_client
    # Always scope client to current_user
    @client = current_user.clients.find(params[:client_id])
  end

  def set_note
    @note = @client.notes.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:content, :note_type)
  end
end
