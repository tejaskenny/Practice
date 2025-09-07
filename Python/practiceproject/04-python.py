#Write a script to merge two dictionaries. If a key exists in both, instead of replacing the value, add the two values together.

############################################# MY 
dict1 = {"a": 10, "b": 20, "c": 30}
dict2 = {"b": 5, "c": 15, "d": 25}

dict3 = {}

for d1 in dict1.keys():
	for  d2 in dict2.keys():
		if d1 == d2:
			dict3[d1] = dict1[d1] + dict2[d2]
for d1 in dict1.keys():
	if d1 not in dict3.keys():
		dict3[d1] = dict1[d1]

for d2 in dict2.keys():
	if d2 not in dict3.keys():
		dict3[d2] = dict2[d2]

print(dict3)


########################################## OPTIMIZED
dict1 = {"a": 10, "b": 20, "c": 30}
dict2 = {"b": 5, "c": 15, "d": 25}

dict3 = {}

for key in set(dict1) | set(dict2):
	dict3[key] = dict1.get(key,0) + dict2.get(key,0)

print(dict3)