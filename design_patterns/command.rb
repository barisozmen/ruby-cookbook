class Command
  def initialize(receiver, &block)
    @receiver, @action = receiver, block
  end
  
  def execute
    @action.call(@receiver)
  end
end


# usage
cmd = Command.new(user) { |u| u.activate! }
cmd.execute