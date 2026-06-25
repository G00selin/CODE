import subprocess

print("Welcome to the tip calculator!")
bill = float(input("What was the total bill? $="))
percent = int(input("What percentage tip? %="))
people = int(input("How many people split the bill? "))
couples = int(input("How many couples split the bill? "))

# Calculates bill with tip
Bill_with_tip = percent / 100 * bill + bill

# Splits bill by # of people
Splitpeople = Bill_with_tip / people
Splitcouple = Bill_with_tip / couples
# rounds to 2 decimal places
Sp = round(Splitpeople, 2)
Sc = round(Splitcouple, 2)
#Prints
print("-----------BREAKDOWN-------------")
print(f"Overall Total With Tip: ${Bill_with_tip}")
print(f"Cost per person with tip: ${Sp}")
print(f"Cost per couple with tip: ${Sc}")


