class Node
  include Comparable

  attr_accessor :data, :left, :right

  def initialize(data = nil)
    self.data = data
    self.left = nil
    self.right = nil
  end

  def <=>(other)
    data.ord <=> other.data.ord
  end
end
