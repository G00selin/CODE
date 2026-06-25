number=int(input("What number do you want to check? "))
mymod=int(input("What divider do you want to check? "))


remain=(number % mymod)
print ("This is the remainder: =>",remain)
if number % mymod == 0:
    print("Great,  number can be deviced by 2!")
else:
    print("Sorry, cannot be cleanly divided by 2!")