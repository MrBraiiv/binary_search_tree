require_relative 'node'
class Tree
  attr_accessor :root, :arr

  def initialize(arr)
    self.arr = arr
    build_tree
  end
# rubocop:disable Matrics/MethodLength

  def build_tree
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
# rubocop:enable matrics/methodlength

  def insert(data)
    curr = root
    curr = curr > data ? curr.left : curr.right until curr.leaf?
    if curr > data
      curr.left = Node.new(data)
    else
      curr.right = Node.new(data)
    end
  end

  def pretty_print(node = root, prefix = '', is_left = true)
    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
  end
end
