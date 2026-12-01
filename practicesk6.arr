use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

data BinTree<a>:
  |leaf(val :: a)
  |node(left :: BinTree<a>, right :: BinTree<a>)
end 

fun count-leaves(t :: BinTree<Number>) -> Number:
  doc: "takes a BinTree and returns the number of leaves in it"
  cases (BinTree) t: 
    |leaf(val) => 1
    |node(left, right) => count-leaves(left) + count-leaves(right)
  end
where:
  small = node(leaf(1), leaf(2))
  big = node(small, leaf(3))
  
  count-leaves(leaf(5)) is 1
  count-leaves(small) is 2 
  count-leaves(big) is 3 
end

fun tree-sum(t :: BinTree<Number>) -> Number:
  doc: "takes a BinTree and returns the sum of the leaf values"
  cases (BinTree) t: 
    |leaf(val) => val 
    |node(left, right) => tree-sum(left) + tree-sum(right)
  end
where: 
  small = node(leaf(1), leaf(2))
  big = node(small, leaf(3))
  
  tree-sum(node(leaf(1), leaf(2))) is 3
    tree-sum(node(small, leaf(4))) is 7
      tree-sum(node(big, leaf(1))) is 7
end

fun count-over(t :: BinTree<Number>) -> Number:
  doc: "takes a BinTree and returns how many leaves have a value greater than 50"
  cases (BinTree) t: 
    |leaf(val) => 
      if val > 50:
        1
      else:
        0
      end
    |node(left, right) => count-over(left) + count-over(right) 
      end 
where:
  small = node(leaf(1), leaf(49))
  big = node(small, leaf(53))
  
  count-over(node(leaf(51), leaf(2))) is 1
  count-over(node(small, leaf(1))) is 0
  count-over(node(big, leaf(1))) is 1
end

fun has-negative(t :: BinTree<Number>) -> Boolean: 
  doc: "takes a BinTree and returns true if any leave value is negative"
  cases (BinTree) t: 
    |leaf(val) => val < 0
    |node(left, right) => has-negative(left) or has-negative(right)
  end
where: 
  small = node(leaf(1), leaf(-1)) 
  big = node(leaf(50), leaf(23)) 
  
  has-negative(node(small, leaf(1))) is true
  has-negative(node(big, leaf(-1))) is true
  has-negative(node(big, leaf(1))) is false
end

fun tree-height(t :: BinTree) -> Number:
  doc: "takes a Bintree and returns the number of nodes on the longest path from the top down to a leaf"
  cases (BinTree) t: 
    |leaf(val) => 0
    |node(left, right) => 1 + num-max(tree-height(left), tree-height(right))
  end
where:
  small = node(leaf(1), leaf(2))
  big = node(node(leaf(1), leaf(20)), leaf(3))
  
  tree-height(node(leaf(1), leaf(2))) is 1
  tree-height(node(small, leaf(3))) is 2
  tree-height(node(big, leaf(4))) is 3
  tree-height(leaf(2)) is 0
end

