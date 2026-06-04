# frozen_string_literal: true

# Event is an immutable value object carrying data for a single life event.
# It serves as the message flowing through the Observer pipeline.
#
# Fields:
#   event_type  - Symbol identifying the category (:work, :study, :exercise, :meal)
#   description - String
#   duration    - Integer (minutes)
#   timestamp   - Time object (auto-generated)
class Event
  attr_reader :event_type, :description, :duration, :timestamp

  def initialize(event_type, description, duration)
    @event_type  = event_type.to_sym
    @description = description
    @duration    = duration
    @timestamp   = Time.now
  end
end
