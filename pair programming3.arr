use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

data Pack:
  | empty-pack
  | item(name :: String, power :: Number, rest :: Pack)
end

data Dungeon:
  | dead-end
  | treasure(coins :: Number)
  | monster(strength :: Number, beyond :: Dungeon)
  | fork(left :: Dungeon, right :: Dungeon)
end

hero-pack = item("sword", 5, item("shield", 3, item("lantern", 1, empty-pack)))

cave = 
  fork(
    monster(4, fork(treasure(50), dead-end)),
    fork(treasure(10), monster(12, treasure(200))))


# Design and implement pack-power, which takes a pack and returns the total power of its items.
# Example behavior:
# empty-pack → 0
# item("stick", 1, empty-pack) → 1
# hero-pack → 9

fun pack-power(p :: Pack) -> Number:
  doc: "takes a pack and returns the total power of its items"
  cases (Pack) p: 
    |empty-pack => 0
    |item(name, power, rest) => power + pack-power(rest)
  end
where:
  pack-power(hero-pack) is 9
  pack-power(empty-pack) is 0
  pack-power(item("stick", 1, empty-pack)) is 1 
end


# Part 2: All the coins
# Design and implement all-coins, which takes a dungeon and returns the total coins in all of its treasures, whether or not a hero could reach them.
# Example behavior:
# dead-end → 0
# treasure(10) → 10
# monster(3, treasure(7)) → 7
# cave → 260

fun all-coins(d :: Dungeon) -> Number:
  doc: "returns the total coins in all of its treasures"
  cases (Dungeon) d:
    | dead-end => 0 
    | treasure(coins) => coins
    | monster(strength, beyond) => all-coins(beyond) 
    | fork(left, right ) => all-coins(left) + all-coins(right)
  end
where:
  all-coins(dead-end) is 0
  all-coins(treasure(10)) is 10 
  all-coins(monster(3, treasure(9))) is 9
  all-coins(cave) is 260
end
  
# Part 3: Reachable coins
# The hero can explore every passage they can get to, and can always go back the way they came.
# Design and implement reachable-coins, which takes a dungeon and a hero's power and returns the total coins in the treasures that hero can reach.
# Example behavior:
# treasure(5), 0 → 5
# cave, 3 → 10
# cave, 9 → 60
# cave, 20 → 260

fun reachable-coins(d :: Dungeon, p :: Number) -> Number:
  doc: "takes a dungeon and a hero's power and returns the total coins in the treasures that hero can reach"
  cases(Dungeon) d: 
    | dead-end => 0 
    | treasure(coins) => coins
    | monster(strength, beyond) => 
      if p > strength:
        reachable-coins(beyond, p)
      else:
        0
         end
    | fork(left, right) => reachable-coins(left, p) + reachable-coins(right, p)
      end
where: 
  reachable-coins(treasure(5), 0) is 5
  reachable-coins(cave, 3) is 10
  reachable-coins(cave, 9) is 60
end


# Design and implement left-behind, which takes a dungeon and a pack and returns how many coins a hero carrying that pack can't reach.
# Example behavior:
# cave, hero-pack → 200
# cave, empty-pack → 250
# cave, item("dragon spear", 15, empty-pack) → 0

fun left-behind(d :: Dungeon, p :: Pack) -> Number:
  doc: "takes a dungeon and a pack and returns how many coins a hero carrying that pack can't reach"
  
  all-coins(d) - reachable-coins(d, pack-power(p))
  
where: 
  left-behind(cave, hero-pack) is 200
  left-behind(cave, empty-pack) is 250
  left-behind(cave, item("dragon spear", 15, empty-pack)) is 0
end

# Part 5 (if you have time)
# In a harder version of the game, doors lock behind the hero, so at each fork the hero picks one passage and can't come back.
# Design and implement best-trip, which takes a dungeon and a hero's power and returns the most coins that hero can collect in one trip.
# Example behavior:
# cave, 3 → 10
# cave, 9 → 50
# cave, 20 → 200

fun best-trip(d :: Dungeon, p :: Number) -> Number:
  doc: "takes a dungeon and a hero's power and returns the most coins that hero can collect in one trip."
 cases(Dungeon) d: 
    | dead-end => 0 
    | treasure(coins) => coins
    | monster(strength, beyond) => 
      if p > strength:
        best-trip(beyond, p)
      else:
        0
         end
    | fork(left, right) => 
      if best-trip(left, p) > best-trip(right, p):
        best-trip(left, p) 
      else: 
        best-trip(right, p) 
      end
  end
where: 
best-trip(cave, 3) is 10
best-trip(cave, 20) is 200
best-trip(cave, 9) is 50
end