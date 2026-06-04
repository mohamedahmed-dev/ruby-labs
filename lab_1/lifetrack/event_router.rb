# frozen_string_literal: true

require_relative 'handler'

# EventRouter is the central dispatcher (Observer Subject / Strategy Context).
# It maintains a list of registered handlers and notifies them of events.
class EventRouter
  def initialize
    @handlers = []
  end

  def register(handler)
    @handlers << handler
  end

  def dispatch(event)
    @handlers.each { |handler| handler.handle(event) }
  end
end
