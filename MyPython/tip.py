#!/data/data/com.termux/files/usr/bin/python

print("Welcome to your tip calculator!")
bill = float(input("ENTER the total bill? $ "))
percent = int(input("ENTER percentage tip? % "))
people = int(input("ENTER # of people? "))
couples = int(input("ENTER # of couples? "))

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


