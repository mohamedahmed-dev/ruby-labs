# frozen_string_literal: true

# Handler is the abstract base class and contract for all event handlers.
# It enforces the Observer/Strategy interface at runtime.
class Handler
  def handle(event)
    raise NotImplementedError, "#{self.class} must implement the handle(event) method"
  end
end
