class Config
  def self.instance
    @instance ||= new
  end
  private_class_method :new
end


# usage
config1 = Config.instance
config2 = Config.instance

puts config.equal?(config2) # true
