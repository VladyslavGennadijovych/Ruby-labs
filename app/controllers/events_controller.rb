class EventsController < ApplicationController
  before_action :set_event, only: %i[show edit update destroy]

  # GET /events
  def index
    @events = Event.all
  end

  # GET /events/:id
  def show
  end

  # GET /events/new
  def new
    @event = Event.new
  end

  # POST /events
def create
  @event = Event.new(event_params)

  if @event.save
    assign_associations(@event, params[:event][:participants_list], params[:event][:locations_list])
    @event.save
    puts "Подію створено: #{@event.inspect}"
    redirect_to @event, notice: "Подію успішно створено."
  else
    puts @event.errors.full_messages
    render :new
  end
end




  # GET /events/:id/edit
  def edit
  end

  # PATCH/PUT /events/:id
  def update
    if @event.update(event_params)
      assign_associations(@event, params[:event][:participants_list], params[:event][:locations_list])
      @event.save
      redirect_to @event, notice: "Подію успішно оновлено."
    else
      render :edit
    end
  end

def destroy
  @event.event_participants.destroy_all  # очищає зв'язки з учасниками
  @event.locations.destroy_all           # якщо locations мають event_id
  @event.destroy

  redirect_to events_url, notice: "Подію успішно видалено."
end


  private

  def set_event
    @event = Event.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to events_url, alert: "Подію не знайдено."
  end

  def event_params
    params.require(:event).permit(:name, :date, :description)
  end

  def assign_associations(event, participants_list, locations_list)
    if participants_list.present?
      participants = participants_list.split(",").map(&:strip).map do |name|
        Participant.find_or_create_by(name: name)
      end
      event.participants = participants
    else
      event.participants.clear
    end

    if locations_list.present?
      locations = locations_list.split(",").map(&:strip).map do |name|
        Location.find_or_create_by(name: name)
      end
      event.locations = locations
    else
      event.locations.clear
    end
  end
end
