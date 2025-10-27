#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Time & Date Extensions - Temporal Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant time and date manipulations
# that ActiveSupport brings to Ruby's temporal classes.

require 'active_support/all'


puts "⏰ ActiveSupport Time & Date Extensions - Temporal Elegance"
puts "=" * 60

# =============================================================================
# TIME EXTENSIONS - The Art of Temporal Manipulation
# =============================================================================

puts "\n🕐 TIME EXTENSIONS"
puts "-" * 30

# Current time with ActiveSupport enhancements
now = Time.current
puts "Current time: #{now}"
puts "  Time.zone => #{Time.zone}"
puts "  Time.zone.name => #{Time.zone.name}"

# Time zone handling - so elegant!
puts "\nTime zone magic:"
puts "  Time.zone = 'Tokyo'"
Time.zone = 'Tokyo'
puts "  Time.current => #{Time.current}"
puts "  Time.zone.now => #{Time.zone.now}"

# Time arithmetic - reads like natural language
puts "\nTime arithmetic:"
puts "  now + 1.day => #{now + 1.day}"
puts "  now + 1.week => #{now + 1.week}"
puts "  now + 1.month => #{now + 1.month}"
puts "  now + 1.year => #{now + 1.year}"

# Time comparisons - intuitive and powerful
puts "\nTime comparisons:"
puts "  now.beginning_of_day => #{now.beginning_of_day}"
puts "  now.end_of_day => #{now.end_of_day}"
puts "  now.beginning_of_week => #{now.beginning_of_week}"
puts "  now.end_of_week => #{now.end_of_week}"
puts "  now.beginning_of_month => #{now.beginning_of_month}"
puts "  now.end_of_month => #{now.end_of_month}"
puts "  now.beginning_of_year => #{now.beginning_of_year}"
puts "  now.end_of_year => #{now.end_of_year}"

# Time inquiry methods - so readable!
puts "\nTime inquiry:"
puts "  now.today? => #{now.today?}"
puts "  now.past? => #{now.past?}"
puts "  now.future? => #{now.future?}"
puts "  now.monday? => #{now.monday?}"
puts "  now.weekend? => #{now.weekend?}"

# Time formatting - beautiful and flexible
puts "\nTime formatting:"
puts "  now.to_s(:db) => #{now.to_s(:db)}"
puts "  now.to_s(:rfc822) => #{now.to_s(:rfc822)}"
puts "  now.to_s(:iso8601) => #{now.to_s(:iso8601)}"
puts "  now.to_s(:long) => #{now.to_s(:long)}"
puts "  now.to_s(:short) => #{now.to_s(:short)}"

# =============================================================================
# DATE EXTENSIONS - Calendar Poetry
# =============================================================================

puts "\n\n📅 DATE EXTENSIONS"
puts "-" * 30

# Date creation and manipulation
today = Date.current
puts "Today: #{today}"

# Date arithmetic - natural language
puts "\nDate arithmetic:"
puts "  today + 1.day => #{today + 1.day}"
puts "  today + 1.week => #{today + 1.week}"
puts "  today + 1.month => #{today + 1.month}"
puts "  today + 1.year => #{today + 1.year}"

# Date boundaries - so intuitive!
puts "\nDate boundaries:"
puts "  today.beginning_of_day => #{today.beginning_of_day}"
puts "  today.end_of_day => #{today.end_of_day}"
puts "  today.beginning_of_week => #{today.beginning_of_week}"
puts "  today.end_of_week => #{today.end_of_week}"
puts "  today.beginning_of_month => #{today.beginning_of_month}"
puts "  today.end_of_month => #{today.end_of_month}"
puts "  today.beginning_of_year => #{today.end_of_year}"
puts "  today.end_of_year => #{today.end_of_year}"

# Date inquiry methods
puts "\nDate inquiry:"
puts "  today.today? => #{today.today?}"
puts "  today.past? => #{today.past?}"
puts "  today.future? => #{today.future?}"
puts "  today.monday? => #{today.monday?}"
puts "  today.weekend? => #{today.weekend?}"

# Date formatting
puts "\nDate formatting:"
puts "  today.to_s(:db) => #{today.to_s(:db)}"
puts "  today.to_s(:long) => #{today.to_s(:long)}"
puts "  today.to_s(:short) => #{today.to_s(:short)}"

# =============================================================================
# DATETIME EXTENSIONS - The Best of Both Worlds
# =============================================================================

puts "\n\n📆 DATETIME EXTENSIONS"
puts "-" * 30

# DateTime creation and manipulation
now_dt = DateTime.current
puts "Current DateTime: #{now_dt}"

# DateTime arithmetic
puts "\nDateTime arithmetic:"
puts "  now_dt + 1.hour => #{now_dt + 1.hour}"
puts "  now_dt + 1.day => #{now_dt + 1.day}"
puts "  now_dt + 1.week => #{now_dt + 1.week}"

# DateTime boundaries
puts "\nDateTime boundaries:"
puts "  now_dt.beginning_of_hour => #{now_dt.beginning_of_hour}"
puts "  now_dt.end_of_hour => #{now_dt.end_of_hour}"
puts "  now_dt.beginning_of_day => #{now_dt.beginning_of_day}"
puts "  now_dt.end_of_day => #{now_dt.end_of_day}"

# =============================================================================
# DURATION EXTENSIONS - Time Spans Made Beautiful
# =============================================================================

puts "\n\n⏱️ DURATION EXTENSIONS"
puts "-" * 30

# Duration creation - so readable!
puts "Duration creation:"
puts "  1.second => #{1.second}"
puts "  1.minute => #{1.minute}"
puts "  1.hour => #{1.hour}"
puts "  1.day => #{1.day}"
puts "  1.week => #{1.week}"
puts "  1.month => #{1.month}"
puts "  1.year => #{1.year}"

# Duration arithmetic
puts "\nDuration arithmetic:"
puts "  1.hour + 30.minutes => #{1.hour + 30.minutes}"
puts "  2.days + 12.hours => #{2.days + 12.hours}"

# Duration conversion
puts "\nDuration conversion:"
puts "  1.hour.to_i => #{1.hour.to_i} (seconds)"
puts "  1.day.to_f => #{1.day.to_f} (days as float)"
puts "  1.week.to_i / 1.day.to_i => #{1.week.to_i / 1.day.to_i} (days in a week)"

# =============================================================================
# ELEGANT TEMPORAL PATTERNS
# =============================================================================

puts "\n\n✨ ELEGANT TEMPORAL PATTERNS"
puts "-" * 30

# Pattern 1: Business day calculations
def business_days_from_now(days)
  current = Date.current
  business_days = 0
  days_to_add = days
  
  while days_to_add > 0
    current += 1.day
    business_days += 1 unless current.weekend?
    days_to_add -= 1
  end
  
  current
end

puts "Business day calculation:"
puts "  5 business days from now: #{business_days_from_now(5)}"

# Pattern 2: Time range generation
def generate_time_ranges(start_time, end_time, interval)
  ranges = []
  current = start_time
  
  while current < end_time
    next_time = current + interval
    ranges << (current...next_time)
    current = next_time
  end
  
  ranges
end

start_time = Time.current.beginning_of_day
end_time = start_time + 1.day
ranges = generate_time_ranges(start_time, end_time, 2.hours)

puts "\nTime range generation:"
puts "  Generated #{ranges.length} ranges of 2 hours each"
ranges.first(3).each_with_index do |range, i|
  puts "    Range #{i + 1}: #{range.begin} to #{range.end}"
end

# Pattern 3: Relative time descriptions
def time_ago_in_words(time)
  now = Time.current
  diff = now - time
  
  case diff
  when 0..59.seconds
    "just now"
  when 1.minute..59.minutes
    "#{diff.to_i / 1.minute} minutes ago"
  when 1.hour..23.hours
    "#{diff.to_i / 1.hour} hours ago"
  when 1.day..6.days
    "#{diff.to_i / 1.day} days ago"
  when 1.week..3.weeks
    "#{diff.to_i / 1.week} weeks ago"
  when 1.month..11.months
    "#{diff.to_i / 1.month} months ago"
  else
    "#{diff.to_i / 1.year} years ago"
  end
end

puts "\nRelative time descriptions:"
puts "  #{time_ago_in_words(Time.current - 5.minutes)}"
puts "  #{time_ago_in_words(Time.current - 2.hours)}"
puts "  #{time_ago_in_words(Time.current - 3.days)}"

# Pattern 4: Time zone conversion utility
def convert_to_timezone(time, timezone)
  time.in_time_zone(timezone)
end

puts "\nTime zone conversion:"
puts "  #{now} in Tokyo: #{convert_to_timezone(now, 'Tokyo')}"
puts "  #{now} in New York: #{convert_to_timezone(now, 'New York')}"
puts "  #{now} in London: #{convert_to_timezone(now, 'London')}"

# Pattern 5: Date range queries
def dates_in_range(start_date, end_date)
  (start_date..end_date).to_a
end

def weekdays_in_range(start_date, end_date)
  dates_in_range(start_date, end_date).reject(&:weekend?)
end

start_date = Date.current
end_date = start_date + 2.weeks

puts "\nDate range queries:"
puts "  All dates: #{dates_in_range(start_date, end_date).length} days"
puts "  Weekdays only: #{weekdays_in_range(start_date, end_date).length} days"

# Pattern 6: Time-based caching keys
def cache_key_for_time(time)
  time.strftime("%Y%m%d%H%M")
end

def cache_key_for_date(date)
  date.strftime("%Y%m%d")
end

puts "\nTime-based caching keys:"
puts "  Time cache key: #{cache_key_for_time(now)}"
puts "  Date cache key: #{cache_key_for_date(today)}"

puts "\n\n🎉 ActiveSupport Time & Date Extensions - Where Time Becomes Poetry!"
puts "These extensions make temporal manipulation intuitive, readable, and joyful."