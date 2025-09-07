#You are given a list of numbers. Write a script to separate even and odd numbers into two different lists.

numbers = [1,2,3,4,5,6,7,8,9,10]
even_number = []
odd_number = []
for number in numbers:
	if number % 2 == 0:
		
		even_number.append(number)
	else:
		
		odd_number.append(number)

print("Even list", even_number)

print("Odd list", odd_number)