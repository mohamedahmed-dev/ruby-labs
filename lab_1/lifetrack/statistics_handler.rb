# frozen_string_literal: true

require_relative 'handler'

# StatisticsHandler is a stateful Concrete Strategy/Observer that counts
# events by type and automatically displays a summary on exit.
class StatisticsHandler < Handler
  def initialize
    @counts = Hash.new(0)
    at_exit { display_summary }
  end

  def handle(event)
    @counts[event.event_type] += 1
  end

  private

  def display_summary
    puts "\n===== Statistics Summary ====="

    if @counts.empty?
      puts 'No events were logged this session.'
    else
      # Ordered explicitly for better UX rather than hash insertion order
      [:work, :study, :exercise, :meal].each do |type|
        count = @counts[type]
        puts "#{type.to_s.upcase}: #{count}" if count > 0
      end
    end

    puts '=============================='
  end
end
