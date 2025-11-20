require "forwardable"

# ---------------------------
# Context
# ---------------------------
class TrafficLight
  extend Forwardable

  attr_accessor :state

  # Delegate actions to current state
  def_delegators :@state, :cycle, :color

  def initialize
    @state = Red.new(self)
  end
end

# ---------------------------
# Base State
# ---------------------------
class LightState
  def initialize(light)
    @light = light
  end

  # Convenience: show current color as text
  def color
    self.class.name
  end
end

# ---------------------------
# Concrete States
# ---------------------------

class Red < LightState
  def cycle
    puts "Red → Green"
    @light.state = Green.new(@light)
  end
end

class Green < LightState
  def cycle
    puts "Green → Yellow"
    @light.state = Yellow.new(@light)
  end
end

class Yellow < LightState
  def cycle
    puts "Yellow → Red"
    @light.state = Red.new(@light)
  end
end

# ---------------------------
# Demo
# ---------------------------

light = TrafficLight.new

puts "Initial: #{light.color}"   # Red
light.cycle                      # Red → Green
puts "Now: #{light.color}"       # Green

light.cycle                      # Green → Yellow
puts "Now: #{light.color}"       # Yellow

light.cycle                      # Yellow → Red
puts "Now: #{light.color}"       # Red

3.times do
  light.cycle                    # cycles repeatedly
end
