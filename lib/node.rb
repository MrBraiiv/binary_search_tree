class Node
  include Comparable

  attr_accessor :data, :left, :right

  def initialize(data = nil)
    self.data = data
    self.left = nil
    self.right = nil
  end

  def leaf?
    left.nil? && right.nil?
  end

  def one_child_node?
    return true if (!left.nil? && right.nil?) || (!right.nil? && left.nil?)
    false
  end

  def <=>(other)
    if other.is_a?(Node)
      data.ord <=> other.data.ord
    elsif other.is_a?(Integer)
      data.ord <=> other
    end
  end
end
