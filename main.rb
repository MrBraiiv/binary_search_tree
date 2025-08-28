require_relative "lib/tree"

tree = Tree.new([1, 7, 4, 23, 8, 9, 4, 3, 5, 7, 9, 67, 6345, 324])
tree.pretty_print
tree.insert(2)
tree.pretty_print
tree.insert(3)
tree.pretty_print
tree.insert(6)
tree.pretty_print
