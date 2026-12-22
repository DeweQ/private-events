class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  def index
    @events = Event.all
  end

  def show
    @event = Event.find(params[:id])
  end

  def new
    @event = Event.new
  end

  def create
    @event = current_user.created_events.new(new_event_params)
    if @event.save
      flash[:notice] = "Success"
      redirect_to root_path
    else
      flash[:alert] = @event.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  private

  def new_event_params
    params.expect(event: [ :title, :details, :location, :date ])
  end
end
