class Vehicle
  def self.for(type)
    const_get(type.capitalize).new
  rescue
    raise "Unknown vehicle: #{type}"
  end
end

class Car < Vehicle; end
class Bike < Vehicle; end

puts Vehicle.for("car")
puts Vehicle.for("bike")
puts Vehicle.for("plane")
