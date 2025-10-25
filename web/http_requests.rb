#!/usr/bin/env ruby

# Making HTTP requests in Ruby
# Note: This file demonstrates the API, but won't execute without network

require 'net/http'
require 'uri'
require 'json'

puts "=== BASIC GET REQUEST ==="

# Simple GET request
uri = URI('https://api.github.com/users/github')
response = Net::HTTP.get_response(uri)

puts "Status: #{response.code}"
puts "Body preview: #{response.body[0..100]}..."

puts "\n=== GET WITH PARAMETERS ==="

uri = URI('https://api.example.com/search')
params = { q: 'ruby', limit: 10 }
uri.query = URI.encode_www_form(params)

# Full example
Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http|
  request = Net::HTTP::Get.new(uri)
  response = http.request(request)
  puts "Status: #{response.code}"
end

puts "\n=== POST REQUEST ==="

uri = URI('https://api.example.com/data')
Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http|
  request = Net::HTTP::Post.new(uri)
  request['Content-Type'] = 'application/json'
  request.body = { name: 'Alice', age: 30 }.to_json

  # response = http.request(request)
  puts "Would send: #{request.body}"
end

puts "\n=== WITH HEADERS ==="

uri = URI('https://api.example.com/data')
Net::HTTP.start(uri.host, uri.port, use_ssl: true) do |http|
  request = Net::HTTP::Get.new(uri)
  request['Authorization'] = 'Bearer TOKEN'
  request['User-Agent'] = 'Ruby Script'

  puts "Headers set: Authorization, User-Agent"
end

puts "\n=== USING HTTPARTY (simpler) ==="

# Uncomment when httparty is installed:
# require 'httparty'
# response = HTTParty.get('https://api.github.com/users/github')
# puts "Status: #{response.code}"
# puts "Body: #{response.parsed_response}"

puts "HTTParty examples available when gem is installed"

puts "\n=== ERROR HANDLING ==="

begin
  uri = URI('https://api.example.com/endpoint')
  response = Net::HTTP.get_response(uri)

  case response
  when Net::HTTPSuccess
    puts "Success: #{response.body}"
  when Net::HTTPRedirection
    puts "Redirect to: #{response['location']}"
  else
    puts "Error: #{response.code}"
  end
rescue SocketError => e
  puts "Network error: #{e.message}"
rescue Timeout::Error
  puts "Request timeout"
end

puts "\nHTTP request examples completed (simulated)"
