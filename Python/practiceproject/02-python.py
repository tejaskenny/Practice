#Given a string of text, count the frequency of each word and print the top 3 most repeated words.

string = "hi hi hello bye hi bye buy say sorry var tejas"

from collections import Counter

words = string.split()

words_count = Counter(words)

top_3 = words_count.most_common(3)


for word,count in top_3:
	print(f"{word}: {count}")
##########################################################

words = string.split()
freq = {}
for word in words:
	if word in freq:
		freq[word] +=1
	else:
		freq[word] = 1

sorted_freq  = sorted(freq.items(), key = lambda x: x[1], reverse=True)

top_3 = sorted_freq[:3]

for word, count in top_3:
    print(f"{word}: {count}")