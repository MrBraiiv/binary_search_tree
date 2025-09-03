require_relative 'node'
require "pry-byebug"
class Tree
  attr_accessor :root

  def initialize(arr)
    build_tree(arr)
  end
  # rubocop:disable matrics/methodlength, matrics/abcSize

  def build_tree(arr)
    mid = (arr.length - 1) / 2
    self.root = Node.new(arr[mid])
    q = [{ node: root, range: [0, arr.length - 1] }]
    until q.empty?
      node = q.first[:node]
      q.first[:range] => start, en_d
      mid = (start + en_d) / 2
      if start <= (mid - 1)
        left_mid = (start + mid - 1) / 2
        node.left = Node.new(arr[left_mid])
        q.push({ node: node.left, range: [start, mid - 1] })
      end
      if (mid + 1) <= en_d
        right_mid = (mid + 1 + en_d) / 2
        node.right = Node.new(arr[right_mid])
        q.push({ node: node.right, range: [mid + 1, en_d] })
      end
      q.shift
    end
    root
  end
  # rubocop:enable Matrics/MethodLength, Matrics/AbcSize

  def insert(data)
    node = root
    node = node > data ? node.left : node.right until node.leaf?
    if node > data
      node.left = Node.new(data)
    else
      node.right = Node.new(data)
    end
  end
  # rubocop:disable Matrics/Methodlength, Matrics/AbcSize

  def delete(data, node = root, skip_root = false)
    parent = node
    node = node > data ? node.left : node.right if skip_root
    until node.data == data
      parent = node
      node = node > data ? node.left : node.right
      return nil if node.nil?

    end
    if node.leaf?
      if parent.left == node
        parent.left = nil
      else
        parent.right = nil
      end
    elsif node.one_child_node?
      child = node.left || node.right
      node.data  = child.data
      node.left  = child.left
      node.right = child.right
    else
      swap_node = node.right
      swap_node = swap_node.left until swap_node.left.nil?
      node.data = swap_node.data
      delete(swap_node.data, node, true)
    end
  end
  # rubocop:enable Matrics/Methodlength, Matrics/AbcSize

  def find(data)
    node = root
    until node.data == data
      node = node > data ? node.left : node.right
      return nil if node.nil?
    end
    node
  end
  # using iteration:

  # def level_order
  #   q = [root]
  #   values = []
  #   until q.empty?
  #     values << q.first.data
  #     yield q.first if block_given?
  #     q << q.first.left unless q.first.left.nil?
  #     q << q.first.right unless q.first.right.nil?
  #     q.shift
  #   end
  #  values unless block_given?
  # end

  # using recursion:

  def level_order(q = [root], values = [], &block)
    values << q.first.data
    block.call(q.first) if block_given?
    q << q.first.left unless q.first.left.nil?
    q << q.first.right unless q.first.right.nil?
    q.shift
    level_order(q, values, &block) unless q.empty?
    values unless block_given?
  end

  def preorder(node = root, values = [], &block)
    values << node.data
    block.call(node) if block_given?
    preorder(node.left, values, &block) unless node.left.nil?
    preorder(node.right, values, &block) unless node.right.nil?
    values unless block_given?
  end

  def inorder(node = root, values = [], &block)
    inorder(node.left, values, &block) unless node.left.nil?
    values << node.data
    block.call(node) if block_given?
    inorder(node.right, values, &block) unless node.right.nil?
    values unless block_given?
  end

  def postorder(node = root, values = [], &block)
    postorder(node.left, values, &block) unless node.left.nil?
    postorder(node.right, values, &block) unless node.right.nil?
    values << node.data
    block.call(node) if block_given?
    values unless block_given?
  end

  def height(data, node = find(data), ht = 0)
    return ht - 1 if data.nil? && node.nil? # nil node case
    return nil if node.nil?

    ht = [height(nil, node.left, ht + 1), height(nil, node.right, ht + 1)].max
  end

  def depth(data)
    node = root
    depth = 0
    until node.data == data
      node = node > data ? node.left : node.right
      return nil if node.nil?

      depth += 1
    end
    depth
  end

  def balanced?
    level_order do |node|
      next if node.leaf?

      left_height = height(nil, node.left) || 0
      right_height = height(nil, node.right) || 0
      return false unless (-1..1).include?(left_height - right_height)
    end
    true
  end

  def rebalance
    return if balanced?

    build_tree(inorder)
  end

  def pretty_print(node = root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end
end
