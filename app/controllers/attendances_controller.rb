class AttendancesController < ApplicationController
  def create
    @attendance = current_user.attendances.new
    @attendance.event = Event.find(params[:id])
    if @attendance.save
      flash.notice = "Successfully signed for an event"
      redirect_to event_path(@attendance.event)
    else
      flash.now.alert = "Something went wrong"
      render event_path(params[:id]), status: :unprocessable_entity
    end
  end

  def destroy
    @attendance = current_user.attendances.find_by(event_id: params[:id])
    @attendance.destroy
    flash.notice = "Successfully unsigned from an event"
    redirect_to event_path(params[:id])
  end
end
