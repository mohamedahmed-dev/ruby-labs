# frozen_string_literal: true

require_relative 'event'
require_relative 'event_router'

# App is the CLI menu loop that gathers user input and dispatches events.
# It acts as the boundary between the user and the system pipeline.
class App
  EVENT_TYPES = {
    '1' => :work,
    '2' => :study,
    '3' => :exercise,
    '4' => :meal
  }.freeze

  def initialize(router)
    @router = router
  end

  def run
    loop do
      show_menu
      choice = gets&.chomp

      break if choice == '5' || choice.nil? # nil handles EOF (Ctrl+D)

      event_type = EVENT_TYPES[choice]

      if event_type.nil?
        puts 'Invalid option. Please choose 1-5.'
        next
      end

      event = build_event(event_type)
      break unless event # Handle EOF gracefully during event building

      @router.dispatch(event)
      puts '✓ Event logged.'
    end
  rescue Interrupt
    puts "\nExiting LifeTrack..."
  end

  private

  def show_menu
    puts "\n=== LifeTrack ==="
    puts '1. Log a work session'
    puts '2. Log a study session'
    puts '3. Log an exercise session'
    puts '4. Log a meal'
    puts '5. Exit'
    print "\nChoose an option: "
  end

  def build_event(event_type)
    print 'Description: '
    description = gets&.chomp
    return nil if description.nil? # Handle EOF gracefully

    duration = 0
    loop do
      print 'Duration (minutes): '
      input = gets&.chomp
      return nil if input.nil? # Handle EOF gracefully

      duration = input.to_i
      break if duration > 0

      puts 'Please enter a valid positive duration greater than 0.'
    end

    Event.new(event_type, description, duration)
  end
end
