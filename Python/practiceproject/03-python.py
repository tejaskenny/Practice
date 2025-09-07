#You have a JSON file with a list of users (name, email, age). Write a script to read the file and
# print only users older than 30.


import json

with open("./03-testdata.json","r") as filedata:
	data = json.load(filedata)

for i in data:
	if i['age'] > 30:
		print (i['name'])