require_rb = File.expand_path('handler', __dir__)
require_relative 'handler'

class ConsoleHandler < Handler
  def call(event)
    puts "\n[#{event.timestamp}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    puts "Event logged to console."
  end
end