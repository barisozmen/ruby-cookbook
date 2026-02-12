#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Inflector & String Manipulation Examples - Linguistic Elegance
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant string manipulation and inflection
# patterns that ActiveSupport provides for working with text.

require 'active_support/all'


puts "🔤 ActiveSupport Inflector & String Manipulation Examples - Linguistic Elegance"
puts "=" * 60

# =============================================================================
# STRING INFLECTION - The Art of Word Transformation
# =============================================================================

puts "\n📝 STRING INFLECTION - The Art of Word Transformation"
puts "-" * 30

# Example 1: Basic string inflection
puts "Basic string inflection:"
puts "  'hello_world'.camelize => #{'hello_world'.camelize}"
puts "  'hello_world'.camelize(:lower) => #{'hello_world'.camelize(:lower)}"
puts "  'HelloWorld'.underscore => #{'HelloWorld'.underscore}"
puts "  'hello_world'.dasherize => #{'hello_world'.dasherize}"
puts "  'hello_world'.humanize => #{'hello_world'.humanize}"
puts "  'hello_world'.titleize => #{'hello_world'.titleize}"

# Example 2: Pluralization and singularization
puts "\nPluralization and singularization:"
puts "  'user'.pluralize => #{'user'.pluralize}"
puts "  'users'.singularize => #{'users'.singularize}"
puts "  'person'.pluralize => #{'person'.pluralize}"
puts "  'people'.singularize => #{'people'.singularize}"
puts "  'child'.pluralize => #{'child'.pluralize}"
puts "  'children'.singularize => #{'children'.singularize}"

# Example 3: Table and class name transformations
puts "\nTable and class name transformations:"
puts "  'User'.tableize => #{'User'.tableize}"
puts "  'users'.classify => #{'users'.classify}"
puts "  'user_profiles'.classify => #{'user_profiles'.classify}"
puts "  'UserProfile'.tableize => #{'UserProfile'.tableize}"

# Example 4: Foreign key transformations
puts "\nForeign key transformations:"
puts "  'User'.foreign_key => #{'User'.foreign_key}"
puts "  'UserProfile'.foreign_key => #{'UserProfile'.foreign_key}"
puts "  'users'.foreign_key => #{'users'.foreign_key}"

# =============================================================================
# ADVANCED INFLECTION PATTERNS
# =============================================================================

puts "\n\n🔬 ADVANCED INFLECTION PATTERNS"
puts "-" * 30

# Example 5: Custom inflection rules
class CustomInflector
  def self.setup_custom_rules
    # Add custom pluralization rules
    ActiveSupport::Inflector.inflections do |inflect|
      inflect.plural(/^(ox)$/i, '\1en')
      inflect.singular(/^(ox)en/i, '\1')
      inflect.irregular('person', 'people')
      inflect.irregular('man', 'men')
      inflect.irregular('child', 'children')
      inflect.irregular('sex', 'sexes')
      inflect.irregular('move', 'moves')
      inflect.irregular('cow', 'kine')
    end
  end
end

# Set up custom rules
CustomInflector.setup_custom_rules

puts "Custom inflection rules:"
puts "  'ox'.pluralize => #{'ox'.pluralize}"
puts "  'oxen'.singularize => #{'oxen'.singularize}"
puts "  'person'.pluralize => #{'person'.pluralize}"
puts "  'people'.singularize => #{'people'.singularize}"

# Example 6: Inflection with numbers
puts "\nInflection with numbers:"
puts "  '1 user'.pluralize => #{'1 user'.pluralize}"
puts "  '2 user'.pluralize => #{'2 user'.pluralize}"
puts "  '0 user'.pluralize => #{'0 user'.pluralize}"

# =============================================================================
# STRING MANIPULATION - Text Processing Elegance
# =============================================================================

puts "\n\n✂️ STRING MANIPULATION - Text Processing Elegance"
puts "-" * 30

# Example 7: String inquiry methods
puts "String inquiry methods:"
puts "  'hello'.blank? => #{'hello'.blank?}"
puts "  '   '.blank? => #{'   '.blank?}"
puts "  ''.blank? => #{''.blank?}"
puts "  'hello'.present? => #{'hello'.present?}"
puts "  'hello'.nil? => #{'hello'.nil?}"

# Example 8: String transformations
puts "\nString transformations:"
puts "  '  hello world  '.strip => #{'  hello world  '.strip}"
puts "  '  hello world  '.squish => #{'  hello world  '.squish}"
puts "  'hello world'.upcase => #{'hello world'.upcase}"
puts "  'HELLO WORLD'.downcase => #{'HELLO WORLD'.downcase}"
puts "  'hello world'.capitalize => #{'hello world'.capitalize}"

# Example 9: String truncation
puts "\nString truncation:"
long_text = "This is a very long string that we want to truncate intelligently"
puts "  '#{long_text}'.truncate(30) => #{long_text.truncate(30)}"
puts "  '#{long_text}'.truncate(30, separator: ' ') => #{long_text.truncate(30, separator: ' ')}"
puts "  '#{long_text}'.truncate(30, omission: '...') => #{long_text.truncate(30, omission: '...')}"

# Example 10: String parameterization
puts "\nString parameterization:"
puts "  'Hello World!'.parameterize => #{'Hello World!'.parameterize}"
puts "  'Café & Restaurant'.parameterize => #{'Café & Restaurant'.parameterize}"
puts "  'Hello World!'.parameterize(separator: '_') => #{'Hello World!'.parameterize(separator: '_')}"

# =============================================================================
# ELEGANT STRING PATTERNS
# =============================================================================

puts "\n\n✨ ELEGANT STRING PATTERNS"
puts "-" * 30

# Example 11: String interpolation with safety
class SafeStringInterpolation
  def self.interpolate(template, variables = {})
    template.gsub(/\{\{(\w+)\}\}/) do |match|
      key = $1.to_sym
      variables[key]&.to_s || match
    end
  end
end

template = "Hello {{name}}, welcome to {{app_name}}!"
variables = { name: 'John', app_name: 'Rails' }

puts "Safe string interpolation:"
puts "  Template: #{template}"
puts "  Variables: #{variables}"
puts "  Result: #{SafeStringInterpolation.interpolate(template, variables)}"

# Example 12: String validation patterns
class StringValidator
  def self.valid_email?(email)
    email.present? && email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  def self.valid_phone?(phone)
    phone.present? && phone.match?(/\A\+?[\d\s\-\(\)]+\z/)
  end

  def self.valid_url?(url)
    url.present? && url.match?(/\Ahttps?:\/\/[\w\-]+(\.[\w\-]+)+([\w\-\.,@?^=%&:\/~\+#]*[\w\-\@?^=%&\/~\+#])?\z/i)
  end
end

puts "\nString validation:"
puts "  'john@example.com' valid email? #{StringValidator.valid_email?('john@example.com')}"
puts "  'invalid-email' valid email? #{StringValidator.valid_email?('invalid-email')}"
puts "  '+1-555-123-4567' valid phone? #{StringValidator.valid_phone?('+1-555-123-4567')}"
puts "  'https://example.com' valid URL? #{StringValidator.valid_url?('https://example.com')}"

# Example 13: String formatting patterns
class StringFormatter
  def self.format_currency(amount, currency = 'USD')
    case currency
    when 'USD'
      "$#{amount.to_f.round(2)}"
    when 'EUR'
      "€#{amount.to_f.round(2)}"
    when 'JPY'
      "¥#{amount.to_i}"
    else
      "#{amount} #{currency}"
    end
  end

  def self.format_phone(phone)
    return phone unless phone.present?
    
    # Remove all non-digit characters
    digits = phone.gsub(/\D/, '')
    
    case digits.length
    when 10
      "(#{digits[0..2]}) #{digits[3..5]}-#{digits[6..9]}"
    when 11
      "+#{digits[0]} (#{digits[1..3]}) #{digits[4..6]}-#{digits[7..10]}"
    else
      phone
    end
  end

  def self.format_name(name)
    return name unless name.present?
    
    name.split.map(&:capitalize).join(' ')
  end
end

puts "\nString formatting:"
puts "  Currency: #{StringFormatter.format_currency(1234.56)}"
puts "  Phone: #{StringFormatter.format_phone('+15551234567')}"
puts "  Name: #{StringFormatter.format_name('john doe')}"

# =============================================================================
# STRING TEMPLATING - Dynamic Content Generation
# =============================================================================

puts "\n\n📄 STRING TEMPLATING - Dynamic Content Generation"
puts "-" * 30

# Example 14: Simple template engine
class SimpleTemplate
  def self.render(template, context = {})
    template.gsub(/\{\{(\w+)\}\}/) do |match|
      key = $1.to_sym
      context[key]&.to_s || match
    end
  end

  def self.render_with_blocks(template, context = {})
    template.gsub(/\{\{(\w+)\}\}/) do |match|
      key = $1.to_sym
      if context[key].respond_to?(:call)
        context[key].call
      else
        context[key]&.to_s || match
      end
    end
  end
end

# Example 15: Email template
email_template = <<~TEMPLATE
  Dear {{name}},
  
  Thank you for your order #{{order_number}}.
  
  Your order total is {{total}} and will be shipped to:
  {{address}}
  
  Best regards,
  {{company_name}}
TEMPLATE

email_context = {
  name: 'John Doe',
  order_number: '12345',
  total: '$99.99',
  address: '123 Main St, New York, NY 10001',
  company_name: 'Acme Corp'
}

puts "Email template rendering:"
puts SimpleTemplate.render(email_template, email_context)

# Example 16: Dynamic content with blocks
dynamic_template = <<~TEMPLATE
  Welcome to {{app_name}}!
  
  {{greeting}}
  
  Your account was created on {{created_at}}.
TEMPLATE

dynamic_context = {
  app_name: 'MyApp',
  greeting: -> { "Hello, #{Time.current.hour < 12 ? 'Good morning' : 'Good afternoon'}!" },
  created_at: Time.current.strftime('%B %d, %Y')
}

puts "\nDynamic template rendering:"
puts SimpleTemplate.render_with_blocks(dynamic_template, dynamic_context)

# =============================================================================
# STRING PARSING - Data Extraction Elegance
# =============================================================================

puts "\n\n🔍 STRING PARSING - Data Extraction Elegance"
puts "-" * 30

# Example 17: CSV parsing
class CsvParser
  def self.parse_line(line, separator = ',')
    line.split(separator).map(&:strip)
  end

  def self.parse_file(content, separator = ',')
    lines = content.split("\n")
    header = parse_line(lines.first, separator)
    
    lines[1..-1].map do |line|
      values = parse_line(line, separator)
      header.zip(values).to_h
    end
  end
end

csv_content = <<~CSV
  name,email,age
  John Doe,john@example.com,30
  Jane Smith,jane@example.com,25
  Bob Johnson,bob@example.com,35
CSV

puts "CSV parsing:"
parsed_csv = CsvParser.parse_file(csv_content)
parsed_csv.each do |row|
  puts "  #{row['name']} (#{row['email']}) - #{row['age']} years old"
end

# Example 18: JSON parsing
class JsonParser
  def self.parse_safe(json_string)
    JSON.parse(json_string)
  rescue JSON::ParserError => e
    { error: "Invalid JSON: #{e.message}" }
  end

  def self.extract_values(json_string, keys)
    data = parse_safe(json_string)
    return data if data[:error]
    
    keys.map { |key| data[key] }
  end
end

json_string = '{"name": "John Doe", "email": "john@example.com", "age": 30}'

puts "\nJSON parsing:"
puts "  Parsed JSON: #{JsonParser.parse_safe(json_string)}"
puts "  Extracted values: #{JsonParser.extract_values(json_string, ['name', 'email'])}"

# =============================================================================
# STRING ENCRYPTION - Security with Elegance
# =============================================================================

puts "\n\n🔐 STRING ENCRYPTION - Security with Elegance"
puts "-" * 30

# Example 19: Simple string encryption
class StringEncryption
  def self.encrypt(text, key = 'secret_key')
    return text unless text.present?
    
    # Simple XOR encryption (not secure for production!)
    encrypted = text.bytes.map { |byte| byte ^ key.bytes.sum % 256 }
    encrypted.pack('C*').unpack1('H*')
  end

  def self.decrypt(encrypted_text, key = 'secret_key')
    return encrypted_text unless encrypted_text.present?
    
    # Simple XOR decryption
    bytes = [encrypted_text].pack('H*').unpack('C*')
    decrypted = bytes.map { |byte| byte ^ key.bytes.sum % 256 }
    decrypted.pack('C*')
  end
end

original_text = "This is a secret message"
encrypted = StringEncryption.encrypt(original_text)
decrypted = StringEncryption.decrypt(encrypted)

puts "String encryption:"
puts "  Original: #{original_text}"
puts "  Encrypted: #{encrypted}"
puts "  Decrypted: #{decrypted}"

# =============================================================================
# DEMONSTRATION - Real-World String Processing
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Real-World String Processing"
puts "-" * 30

# Example 20: User input sanitization
class InputSanitizer
  def self.sanitize_name(name)
    return '' unless name.present?
    
    name.strip
        .squish
        .gsub(/[^a-zA-Z\s\-']/, '')
        .split
        .map(&:capitalize)
        .join(' ')
  end

  def self.sanitize_email(email)
    return '' unless email.present?
    
    email.strip.downcase
  end

  def self.sanitize_phone(phone)
    return '' unless phone.present?
    
    phone.gsub(/\D/, '')
  end

  def self.sanitize_text(text, max_length = 1000)
    return '' unless text.present?
    
    text.strip
        .squish
        .truncate(max_length)
  end
end

# Test input sanitization
test_inputs = {
  name: "  john   doe  ",
  email: "  JOHN@EXAMPLE.COM  ",
  phone: "+1 (555) 123-4567",
  text: "This is a very long text that should be truncated because it exceeds the maximum length allowed for this field and we want to make sure it doesn't break our layout or cause any issues with our database storage."
}

puts "Input sanitization:"
test_inputs.each do |field, value|
  sanitized = case field
  when :name
    InputSanitizer.sanitize_name(value)
  when :email
    InputSanitizer.sanitize_email(value)
  when :phone
    InputSanitizer.sanitize_phone(value)
  when :text
    InputSanitizer.sanitize_text(value, 50)
  end
  
  puts "  #{field}: '#{value}' => '#{sanitized}'"
end

puts "\n\n🎉 ActiveSupport Inflector & String Manipulation Examples - Where Text Meets Elegance!"
puts "These patterns make string processing intuitive, powerful, and maintainable."