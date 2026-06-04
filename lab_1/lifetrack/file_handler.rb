# frozen_string_literal: true

require_relative 'handler'
require 'fileutils'

# FileHandler is a Concrete Strategy/Observer that appends event summaries to a log file.
class FileHandler < Handler
  def initialize(file_path = 'logs/events.log')
    @file_path = file_path
  end

  def handle(event)
    ensure_directory_exists

    formatted_time = event.timestamp.strftime('%Y-%m-%d %H:%M')
    event_label    = event.event_type.to_s.upcase
    line           = "[#{formatted_time}] #{event_label} — #{event.description} (#{event.duration} min)\n"

    File.open(@file_path, 'a') { |file| file.write(line) }
  end

  private

  def ensure_directory_exists
    directory = File.dirname(@file_path)
    FileUtils.mkdir_p(directory) unless Dir.exist?(directory)
  end
end
