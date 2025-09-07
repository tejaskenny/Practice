#Write a script that accepts two command-line arguments: --filename and --word. 
#The script should check if the word exists inside the file and print the number of occurrences.


#import sys
import argparse

#if len(sys.argv) > 3:
#	print("Provide file naem and word only")
#	sys.exit(1)

#filename = sys.argv[1]
#word = sys.argv[2]

parser= argparse.ArgumentParser(description="Count occurrences of a word in a file")
parser.add_argument("--filename", required=True,help="Path to file")
parser.add_argument("--word",required=True,help="Wordto get")
args = parser.parse_args()
count = 0
with open(args.filename, "r") as filedata:
	for line in filedata:
		if args.word in line:
			count += line.count(args.word)

print(args.word,"  total count:",count)