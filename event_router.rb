class EventRouter
  def initialize
    @handlers = []
  end

  def register_handler(handler)
    @handlers << handler
  end

  def dispatch(event)
    @handlers.each { |handler| handler.call(event) }
  end
end