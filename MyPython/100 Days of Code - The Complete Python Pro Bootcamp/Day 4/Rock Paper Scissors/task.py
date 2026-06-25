import random

rock = '''
    _______
---'   ____)
      (_____)
      (_____)
      (____)
---.__(___)
'''

paper = '''
    _______
---'   ____)____
          ______)
          _______)
         _______)
---.__________)
'''

scissors = '''
    _______
---'   ____)____
          ______)
       __________)
      (____)
---.__(___)
'''

game_images = [rock, paper, scissors]


def print_side_by_side(image1, image2):
    """Prints two multi-line ASCII art strings side by side."""
    lines1 = image1.strip().split('\n')
    lines2 = image2.strip().split('\n')

    # Ensure both lists of lines have the same length for correct pairing
    max_len = max(len(lines1), len(lines2))
    lines1.extend([''] * (max_len - len(lines1)))
    lines2.extend([''] * (max_len - len(lines2)))

    for line1, line2 in zip(lines1, lines2):
        # Concatenate lines with some space in between
        print(f"{line1}   {line2}")


user_choice = int(input("What do you chose? Type 0 for Rock, 1 for Paper or 2 for Scissors: "))

if user_choice >= 0 and user_choice <= 2:
    computer_choice = random.randint(0, 2)

    print("\nYour choice (left) vs Computer's choice (right):")
    print_side_by_side(game_images[user_choice], game_images[computer_choice])
    print("\n")  # Add extra space for readability

    # Game logic remains the same
    if user_choice == 0 and computer_choice == 2:
        print("You win!")
    elif computer_choice == 0 and user_choice == 2:
        print("You lose!")
    elif computer_choice > user_choice:
        print("You lose!")
    elif user_choice > computer_choice:
        print("You win!")
    elif computer_choice == user_choice:
        print("It's a draw!")

else:
    print("You typed an invalid number. You lose!")