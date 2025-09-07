#You have a list of dictionaries like [{ "id": 1, "name": "Alice"}, { "id": 2, "name": "Bob"}].
# Write a script to convert this into a JSON file.

import json
dicts = [{ "id": 1, "name": "Alice"}, { "id": 2, "name": "Bob"}]

with open("06-testdata.json","w") as f:
	data=json.dump(dicts,f,indent=4)