require_relative 'handler'

class HtmlHandler < Handler
  def initialize(html_file = 'dashboard.html')
    @html_file = html_file
    @events = [] 
  end

  def call(event)
    @events << event
    regenerate_html
  end

  private

  def regenerate_html
    File.open(@html_file, 'w') do |file|
      file.puts "<html><head><title>LifeTrack Dashboard</title></head><body style='font-family:sans-serif; padding:20px;'>"
      file.puts "<h1>LifeTrack Live Dashboard</h1><ul>"
      
      @events.reverse_each do |ev|
        file.puts "<li><strong>[#{ev.timestamp}] #{ev.type.upcase}</strong> — #{ev.description} (#{ev.duration} mins)</li>"
      end

      file.puts "</ul></body></html>"
    end
  end
end