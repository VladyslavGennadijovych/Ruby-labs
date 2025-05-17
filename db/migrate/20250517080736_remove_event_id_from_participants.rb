class RemoveEventIdFromParticipants < ActiveRecord::Migration[8.0]
  def change
    remove_column :participants, :event_id, :integer
  end
end
