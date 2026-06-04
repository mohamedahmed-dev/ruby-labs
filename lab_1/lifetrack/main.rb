# frozen_string_literal: true

# main.rb — Entry point and wiring script for LifeTrack.
# Contains no business logic; only requires dependencies and wires the components together.

require_relative 'event_router'
require_relative 'console_handler'
require_relative 'file_handler'
require_relative 'statistics_handler'
require_relative 'app'

# --- Wiring ---

router = EventRouter.new

router.register(ConsoleHandler.new)
router.register(FileHandler.new)
router.register(StatisticsHandler.new)

app = App.new(router)
app.run
