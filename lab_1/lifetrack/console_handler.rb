# frozen_string_literal: true

require_relative 'handler'

# ConsoleHandler is a Concrete Strategy/Observer that prints event summaries to STDOUT.
class ConsoleHandler < Handler
  def handle(event)
    formatted_time = event.timestamp.strftime('%Y-%m-%d %H:%M')
    event_label    = event.event_type.to_s.upcase

    puts "[#{formatted_time}] #{event_label} — #{event.description} (#{event.duration} min)"
  end
end
