require "time"

module ApplicationHelper
  def truncate(text, max_length, omission = "...")
    return "" if text.nil?
    text = text.to_s
    text.length > max_length ? text[0, max_length - omission.length] + omission : text
  end

  def format_time(value, format)
    return "" if value.nil?
    time = value.is_a?(Time) ? value : Time.parse(value.to_s) rescue nil
    time ? time.strftime(format) : value.to_s
  end
end
