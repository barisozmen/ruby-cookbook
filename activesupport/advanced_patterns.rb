#!/usr/bin/env ruby
# frozen_string_literal: true

# ActiveSupport Advanced Patterns - Elegant Ruby Mastery
# Following the Rails doctrine: Optimize for programmer happiness and exalt beautiful code
#
# This file demonstrates the most elegant patterns that combine multiple
# ActiveSupport features to create powerful, maintainable applications.

require 'active_support/all'


puts "🚀 ActiveSupport Advanced Patterns - Elegant Ruby Mastery"
puts "=" * 60

# =============================================================================
# ELEGANT DATA MODELS - The Foundation of Beautiful Code
# =============================================================================

puts "\n🏗️ ELEGANT DATA MODELS - The Foundation of Beautiful Code"
puts "-" * 30

# Example 1: A beautiful User model with multiple concerns
class User
  include ActiveSupport::Concern
  
  # Include multiple concerns for elegant composition
  include Loggable
  include Cacheable
  include Serializable
  include Validatable
  include SoftDeletable
  include Configurable
  include Callbackable
  
  attr_accessor :id, :name, :email, :phone, :created_at, :updated_at, :deleted_at, :version
  
  # Class-level configuration
  cache_duration 1.hour
  cache_key_prefix -> { 'user' }
  json_attributes :id, :name, :email, :phone, :created_at
  soft_delete_column :deleted_at
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @id ||= rand(1000)
    @created_at ||= Time.current
    @updated_at ||= Time.current
    @version ||= 1
  end
  
  # Instance methods
  def full_name
    "#{name} (#{email})"
  end
  
  def cache_key
    "#{self.class.cache_key_prefix}/#{id}:#{updated_at.to_i}"
  end
  
  def to_s
    "#{self.class.name}(id: #{id}, name: #{name})"
  end
  
  # Callback methods
  def log_user_creation
    log("User #{name} was created")
  end
  
  def log_user_update
    log("User #{name} was updated")
  end
end

# Set up callbacks
User.on(:created, :log_user_creation)
User.on(:updated, :log_user_update)

# Create and demonstrate the user
user = User.new(name: 'John Doe', email: 'john@example.com', phone: '+1-555-123-4567')
puts "Created user: #{user}"
puts "  Cache key: #{user.cache_key}"
puts "  JSON: #{user.to_json}"

# =============================================================================
# ELEGANT SERVICE OBJECTS - Business Logic Beauty
# =============================================================================

puts "\n\n⚙️ ELEGANT SERVICE OBJECTS - Business Logic Beauty"
puts "-" * 30

# Example 2: A beautiful service object with instrumentation
class UserRegistrationService
  include ActiveSupport::Concern
  include Loggable
  
  attr_reader :user, :errors
  
  def initialize(user_params)
    @user_params = user_params
    @errors = []
    @user = nil
  end
  
  def call
    ActiveSupport::Notifications.instrument('user_registration.start', @user_params) do
      validate_input
      return false if @errors.any?
      
      create_user
      send_welcome_email
      create_user_profile
      setup_notifications
      
      log("User registration completed for #{@user.name}")
      true
    end
  rescue => e
    @errors << e.message
    log_error(e)
    false
  end
  
  private
  
  def validate_input
    @errors << "Name is required" if @user_params[:name].blank?
    @errors << "Email is required" if @user_params[:email].blank?
    @errors << "Invalid email format" unless valid_email?(@user_params[:email])
  end
  
  def create_user
    @user = User.new(@user_params)
    @user.trigger_callback(:created)
  end
  
  def send_welcome_email
    ActiveSupport::Notifications.instrument('email.welcome', user_id: @user.id) do
      log("Sending welcome email to #{@user.email}")
      sleep(0.1) # Simulate email sending
    end
  end
  
  def create_user_profile
    ActiveSupport::Notifications.instrument('profile.create', user_id: @user.id) do
      log("Creating profile for #{@user.name}")
      sleep(0.05)
    end
  end
  
  def setup_notifications
    ActiveSupport::Notifications.instrument('notifications.setup', user_id: @user.id) do
      log("Setting up notifications for #{@user.name}")
      sleep(0.03)
    end
  end
  
  def valid_email?(email)
    email.present? && email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end
end

# Demonstrate the service
service = UserRegistrationService.new(
  name: 'Jane Smith',
  email: 'jane@example.com',
  phone: '+1-555-987-6543'
)

puts "Running user registration service:"
result = service.call
puts "  Success: #{result}"
puts "  Errors: #{service.errors}"
puts "  User: #{service.user}"

# =============================================================================
# ELEGANT QUERY OBJECTS - Data Access Beauty
# =============================================================================

puts "\n\n🔍 ELEGANT QUERY OBJECTS - Data Access Beauty"
puts "-" * 30

# Example 3: A beautiful query object with caching and instrumentation
class UserQuery
  include ActiveSupport::Concern
  include Cacheable
  
  attr_reader :filters, :sort_by, :sort_direction, :limit, :offset
  
  def initialize(filters: {}, sort_by: :created_at, sort_direction: :desc, limit: 50, offset: 0)
    @filters = filters
    @sort_by = sort_by
    @sort_direction = sort_direction
    @limit = limit
    @offset = offset
  end
  
  def call
    ActiveSupport::Notifications.instrument('user_query.execute', {
      filters: @filters,
      sort_by: @sort_by,
      limit: @limit
    }) do
      cache_key = build_cache_key
      
      Rails.cache.fetch(cache_key, expires_in: 5.minutes) do
        execute_query
      end
    end
  end
  
  def count
    ActiveSupport::Notifications.instrument('user_query.count', filters: @filters) do
      execute_count_query
    end
  end
  
  def paginated(page: 1, per_page: 25)
    offset = (page - 1) * per_page
    UserQuery.new(
      filters: @filters,
      sort_by: @sort_by,
      sort_direction: @sort_direction,
      limit: per_page,
      offset: offset
    )
  end
  
  private
  
  def build_cache_key
    "user_query:#{@filters.hash}:#{@sort_by}:#{@sort_direction}:#{@limit}:#{@offset}"
  end
  
  def execute_query
    # Simulate database query
    users = generate_mock_users
    users = apply_filters(users)
    users = apply_sorting(users)
    users = apply_pagination(users)
    users
  end
  
  def execute_count_query
    users = generate_mock_users
    users = apply_filters(users)
    users.length
  end
  
  def generate_mock_users
    [
      User.new(id: 1, name: 'Alice Johnson', email: 'alice@example.com', created_at: 1.day.ago),
      User.new(id: 2, name: 'Bob Smith', email: 'bob@example.com', created_at: 2.days.ago),
      User.new(id: 3, name: 'Charlie Brown', email: 'charlie@example.com', created_at: 3.days.ago),
      User.new(id: 4, name: 'Diana Prince', email: 'diana@example.com', created_at: 4.days.ago),
      User.new(id: 5, name: 'Eve Adams', email: 'eve@example.com', created_at: 5.days.ago)
    ]
  end
  
  def apply_filters(users)
    users = users.select { |u| u.name.include?(@filters[:name]) } if @filters[:name].present?
    users = users.select { |u| u.email.include?(@filters[:email]) } if @filters[:email].present?
    users
  end
  
  def apply_sorting(users)
    users.sort_by { |u| u.send(@sort_by) }
         .tap { |sorted| sorted.reverse! if @sort_direction == :desc }
  end
  
  def apply_pagination(users)
    users[@offset, @limit] || []
  end
end

# Demonstrate the query object
query = UserQuery.new(filters: { name: 'a' }, sort_by: :name, limit: 3)
puts "Running user query:"
results = query.call
puts "  Results: #{results.map(&:name)}"
puts "  Count: #{query.count}"

# =============================================================================
# ELEGANT FORM OBJECTS - Input Handling Beauty
# =============================================================================

puts "\n\n📝 ELEGANT FORM OBJECTS - Input Handling Beauty"
puts "-" * 30

# Example 4: A beautiful form object with validation and serialization
class UserRegistrationForm
  include ActiveSupport::Concern
  include Serializable
  
  attr_accessor :name, :email, :phone, :password, :password_confirmation, :terms_accepted
  attr_reader :errors, :user
  
  json_attributes :name, :email, :phone
  
  def initialize(attributes = {})
    attributes.each { |key, value| send("#{key}=", value) }
    @errors = []
    @user = nil
  end
  
  def valid?
    @errors.clear
    validate_name
    validate_email
    validate_phone
    validate_password
    validate_terms
    @errors.empty?
  end
  
  def save
    return false unless valid?
    
    ActiveSupport::Notifications.instrument('user_form.save', attributes: as_json) do
      @user = User.new(
        name: name,
        email: email,
        phone: phone
      )
      
      @user.trigger_callback(:created)
      true
    end
  end
  
  def persisted?
    @user&.id.present?
  end
  
  private
  
  def validate_name
    @errors << "Name is required" if name.blank?
    @errors << "Name must be at least 2 characters" if name.present? && name.length < 2
  end
  
  def validate_email
    @errors << "Email is required" if email.blank?
    @errors << "Email format is invalid" if email.present? && !valid_email?
  end
  
  def validate_phone
    @errors << "Phone is required" if phone.blank?
    @errors << "Phone format is invalid" if phone.present? && !valid_phone?
  end
  
  def validate_password
    @errors << "Password is required" if password.blank?
    @errors << "Password must be at least 8 characters" if password.present? && password.length < 8
    @errors << "Password confirmation doesn't match" if password != password_confirmation
  end
  
  def validate_terms
    @errors << "Terms must be accepted" unless terms_accepted
  end
  
  def valid_email?
    email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end
  
  def valid_phone?
    phone.match?(/\A\+?[\d\s\-\(\)]+\z/)
  end
end

# Demonstrate the form object
form = UserRegistrationForm.new(
  name: 'John Doe',
  email: 'john@example.com',
  phone: '+1-555-123-4567',
  password: 'password123',
  password_confirmation: 'password123',
  terms_accepted: true
)

puts "User registration form:"
puts "  Valid: #{form.valid?}"
puts "  Errors: #{form.errors}"
puts "  JSON: #{form.to_json}"

if form.valid?
  form.save
  puts "  User created: #{form.user}"
end

# =============================================================================
# ELEGANT POLICY OBJECTS - Authorization Beauty
# =============================================================================

puts "\n\n🔐 ELEGANT POLICY OBJECTS - Authorization Beauty"
puts "-" * 30

# Example 5: A beautiful policy object with caching and instrumentation
class UserPolicy
  include ActiveSupport::Concern
  include Cacheable
  
  attr_reader :user, :record
  
  def initialize(user, record)
    @user = user
    @record = record
  end
  
  def show?
    ActiveSupport::Notifications.instrument('policy.user.show', {
      user_id: @user&.id,
      record_id: @record&.id
    }) do
      return true if @user&.id == @record&.id
      return true if admin?
      false
    end
  end
  
  def edit?
    ActiveSupport::Notifications.instrument('policy.user.edit', {
      user_id: @user&.id,
      record_id: @record&.id
    }) do
      return true if @user&.id == @record&.id
      return true if admin?
      false
    end
  end
  
  def destroy?
    ActiveSupport::Notifications.instrument('policy.user.destroy', {
      user_id: @user&.id,
      record_id: @record&.id
    }) do
      return false if @user&.id == @record&.id # Can't delete yourself
      return true if admin?
      false
    end
  end
  
  def index?
    ActiveSupport::Notifications.instrument('policy.user.index', {
      user_id: @user&.id
    }) do
      return true if @user.present?
      false
    end
  end
  
  private
  
  def admin?
    @user&.email&.include?('admin')
  end
end

# Demonstrate the policy object
admin_user = User.new(id: 1, name: 'Admin User', email: 'admin@example.com')
regular_user = User.new(id: 2, name: 'Regular User', email: 'user@example.com')
other_user = User.new(id: 3, name: 'Other User', email: 'other@example.com')

puts "User policy demonstration:"
puts "  Admin can show other user: #{UserPolicy.new(admin_user, other_user).show?}"
puts "  Regular user can show themselves: #{UserPolicy.new(regular_user, regular_user).show?}"
puts "  Regular user can't show other user: #{UserPolicy.new(regular_user, other_user).show?}"
puts "  Admin can destroy other user: #{UserPolicy.new(admin_user, other_user).destroy?}"
puts "  Regular user can't destroy themselves: #{UserPolicy.new(regular_user, regular_user).destroy?}"

# =============================================================================
# ELEGANT BACKGROUND JOBS - Async Processing Beauty
# =============================================================================

puts "\n\n⚡ ELEGANT BACKGROUND JOBS - Async Processing Beauty"
puts "-" * 30

# Example 6: A beautiful background job with instrumentation and error handling
class UserEmailJob
  include ActiveSupport::Concern
  include Loggable
  
  attr_reader :user_id, :email_type, :retry_count
  
  def initialize(user_id, email_type, retry_count: 0)
    @user_id = user_id
    @email_type = email_type
    @retry_count = retry_count
  end
  
  def perform
    ActiveSupport::Notifications.instrument('job.user_email.start', {
      user_id: @user_id,
      email_type: @email_type,
      retry_count: @retry_count
    }) do
      user = find_user
      return unless user
      
      send_email(user)
      log("Email sent to #{user.email}")
    end
  rescue => e
    handle_error(e)
  end
  
  private
  
  def find_user
    # Simulate user lookup
    User.new(id: @user_id, name: 'John Doe', email: 'john@example.com')
  end
  
  def send_email(user)
    ActiveSupport::Notifications.instrument('email.send', {
      user_id: user.id,
      email_type: @email_type
    }) do
      case @email_type
      when :welcome
        log("Sending welcome email to #{user.email}")
      when :password_reset
        log("Sending password reset email to #{user.email}")
      when :notification
        log("Sending notification email to #{user.email}")
      end
      
      sleep(0.1) # Simulate email sending
    end
  end
  
  def handle_error(error)
    log_error(error)
    
    if @retry_count < 3
      log("Retrying job in 5 minutes (attempt #{@retry_count + 1})")
      # In a real app, you'd schedule a retry
      UserEmailJob.new(@user_id, @email_type, retry_count: @retry_count + 1)
    else
      log("Job failed after 3 retries")
    end
  end
end

# Demonstrate the background job
job = UserEmailJob.new(123, :welcome)
puts "Running background job:"
job.perform

# =============================================================================
# ELEGANT API RESPONSES - Response Handling Beauty
# =============================================================================

puts "\n\n🌐 ELEGANT API RESPONSES - Response Handling Beauty"
puts "-" * 30

# Example 7: A beautiful API response builder with serialization and caching
class ApiResponseBuilder
  include ActiveSupport::Concern
  include Serializable
  
  attr_reader :data, :meta, :errors, :status
  
  def initialize(data: nil, meta: {}, errors: [], status: :ok)
    @data = data
    @meta = meta
    @errors = errors
    @status = status
  end
  
  def success?
    @errors.empty?
  end
  
  def as_json(options = {})
    {
      success: success?,
      data: serialize_data(@data, options),
      meta: @meta,
      errors: @errors,
      status: @status
    }
  end
  
  def to_json(options = {})
    as_json(options).to_json(options)
  end
  
  def cache_key
    "api_response:#{@data.hash}:#{@meta.hash}:#{@status}"
  end
  
  def cached_response(expires_in: 1.hour)
    Rails.cache.fetch(cache_key, expires_in: expires_in) do
      to_json
    end
  end
  
  private
  
  def serialize_data(data, options)
    case data
    when Array
      data.map { |item| serialize_item(item, options) }
    when Hash
      data.transform_values { |value| serialize_item(value, options) }
    else
      serialize_item(data, options)
    end
  end
  
  def serialize_item(item, options)
    if item.respond_to?(:as_json)
      item.as_json(options)
    else
      item
    end
  end
end

# Demonstrate the API response builder
users = [
  User.new(id: 1, name: 'Alice', email: 'alice@example.com'),
  User.new(id: 2, name: 'Bob', email: 'bob@example.com')
]

response = ApiResponseBuilder.new(
  data: { users: users },
  meta: { total: users.length, page: 1, per_page: 25 },
  status: :ok
)

puts "API response:"
puts "  Success: #{response.success?}"
puts "  JSON: #{response.to_json}"

# =============================================================================
# DEMONSTRATION - Complete Application Pattern
# =============================================================================

puts "\n\n🎭 DEMONSTRATION - Complete Application Pattern"
puts "-" * 30

# Example 8: A complete application pattern combining all elements
class UserManagementSystem
  include ActiveSupport::Concern
  include Loggable
  
  def self.register_user(user_params)
    ActiveSupport::Notifications.instrument('user_management.register', user_params) do
      # Step 1: Validate input
      form = UserRegistrationForm.new(user_params)
      unless form.valid?
        return ApiResponseBuilder.new(
          errors: form.errors,
          status: :unprocessable_entity
        )
      end
      
      # Step 2: Create user
      service = UserRegistrationService.new(user_params)
      unless service.call
        return ApiResponseBuilder.new(
          errors: service.errors,
          status: :internal_server_error
        )
      end
      
      # Step 3: Queue background job
      UserEmailJob.new(service.user.id, :welcome)
      
      # Step 4: Return success response
      ApiResponseBuilder.new(
        data: { user: service.user },
        meta: { message: 'User registered successfully' },
        status: :created
      )
    end
  end
  
  def self.list_users(filters: {}, page: 1, per_page: 25)
    ActiveSupport::Notifications.instrument('user_management.list', { filters: filters, page: page }) do
      query = UserQuery.new(filters: filters)
      paginated_query = query.paginated(page: page, per_page: per_page)
      
      users = paginated_query.call
      total_count = query.count
      
      ApiResponseBuilder.new(
        data: { users: users },
        meta: {
          total: total_count,
          page: page,
          per_page: per_page,
          total_pages: (total_count.to_f / per_page).ceil
        },
        status: :ok
      )
    end
  end
end

# Demonstrate the complete system
puts "Complete user management system:"

# Register a user
registration_response = UserManagementSystem.register_user(
  name: 'Complete User',
  email: 'complete@example.com',
  phone: '+1-555-999-8888',
  password: 'password123',
  password_confirmation: 'password123',
  terms_accepted: true
)

puts "  Registration response: #{registration_response.to_json}"

# List users
list_response = UserManagementSystem.list_users(filters: { name: 'a' }, page: 1, per_page: 2)
puts "  List response: #{list_response.to_json}"

puts "\n\n🎉 ActiveSupport Advanced Patterns - Where Elegance Meets Mastery!"
puts "These patterns demonstrate how ActiveSupport enables beautiful, maintainable, and powerful Ruby applications."