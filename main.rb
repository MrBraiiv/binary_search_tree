require_relative "lib/tree"

tree = Tree.new((Array.new(15) { rand(1..100) }).sort)
tree.pretty_print
puts tree.balanced?
tree.insert 200
tree.insert 432
tree.pretty_print
tree.rebalance
tree.pretty_print
tree.preorder { |n| p n.data }
tree.inorder { |n| p n.data }
tree.postorder { |n| p n.data }
