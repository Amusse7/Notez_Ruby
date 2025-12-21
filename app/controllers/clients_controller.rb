class ClientsController < ApplicationController
  before_action :set_client, only: [ :show, :edit, :update, :destroy ]

  def index
    @status = params[:status]
    @q = params[:q]

    # Start with only this user's clients
    @clients = current_user.clients.order(:name)

    # Optional filter by status (lead/active/archived)
    if @status.present? && Client.statuses.key?(@status)
      @clients = @clients.where(status: @status)
    end

    # Simple search by name or company
    if @q.present?
      query = "%#{@q.downcase}%"
      @clients = @clients.where(
        "LOWER(name) LIKE ? OR LOWER(company) LIKE ?",
        query, query
      )
    end
  end

  def show
    # Notes for this client, newest first
    @notes = @client.notes.recent_first
    @note = @client.notes.build  # for the "new note" form on the page
  end

  def new
    @client = current_user.clients.build
  end

  def create
    @client = current_user.clients.build(client_params)

    if @client.save
      redirect_to @client, notice: "Client was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @client.update(client_params)
      redirect_to @client, notice: "Client was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_path, notice: "Client was successfully deleted."
  end

  private

  def set_client
    # Ensures users can only access their own clients
    @client = current_user.clients.find(params[:id])
  end

  def client_params
    params.require(:client).permit(
      :name,
      :company,
      :email,
      :phone,
      :status
      # tags will come later
    )
  end
end
