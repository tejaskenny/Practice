#Write a script that reads a log file and prints only the lines that contain the word "ERROR".
# Also count how many error lines exist.

count = 0
with open("./05-testdata.log") as filedata:
########################proper
	for line in filedata:
		if "ERROR" in line:
			print(line)
			count +=1
	errorcount = count
	count = 0
print(errorcount)
############################ Advance
with open("./05-testdata.log") as filedata:
	import re
	for line in filedata:
		if re.search('ERROR', line):

			print(line)

