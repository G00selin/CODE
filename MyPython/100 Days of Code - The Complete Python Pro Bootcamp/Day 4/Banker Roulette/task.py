import random

friends = ["Alice", "Bob", "Charlie", "David", "Emanuel"]

#Option 1
print (random.choice(friends))

# Option 2
random_index = (random.randint(0,4))
print(friends[random_index])

#
# position = int(input("Enter 1 - 50 to know which state joined the American Union => Enter value here =>: "))
# real = position - 1
# print (states[real], "Was the number", position, "state to join the Union")