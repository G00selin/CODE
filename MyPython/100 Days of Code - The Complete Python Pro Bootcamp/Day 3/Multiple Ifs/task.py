print("Welcome to the rollercoaster!")
height = int(input("What is your height in cm? "))
bill = 0
if height >= 120:
    print("You can ride the rollercoaster")
    age = int(input("What is your age? "))
    if age <= 12:
        bill = 12
        print("Please pay $5.")
    elif age <= 18:
        bill = 7
        print("Please pay $7.")
    else:
        bill = 12
        print("Please pay $12.")
    Do_You_Want_Photos = input("Do you want photos? y = yes or n = no? ")
    if Do_You_Want_Photos == "y":
        bill += 3
    print(f"This is your final bill {bill}")


else:
    print("Sorry you have to grow taller before you can ride.")
