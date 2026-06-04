require_relative 'handler'

class FileHandler < Handler
  def initialize(log_file = 'lifetrack.log')
    @log_file = log_file
  end

  def call(event)
    File.open(@log_file, 'a') do |file|
      file.puts "[#{event.timestamp}] #{event.type.upcase} — #{event.description} (#{event.duration} min)"
    end
  end
end