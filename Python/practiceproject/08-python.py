#Write a script that connects to a given host and port (like 127.0.0.1:80) and
# prints whether the port is open or closed.

import socket
import argparse

parser = argparse.ArgumentParser(description="check openport status")
parser.add_argument("--host",required=True,help="Pass the host value(eg. 127.0.0.1)")
parser.add_argument("--port",required=True,type=int,help="Pass the port")

args = parser.parse_args()
print (f"Checking if  script is able to connect {args.host} for {args.port} port")

s = socket.socket(socket.AF_INET,socket.SOCK_STREAM)

s.settimeout(3)

try:
	s.connect((args.host, args.port))
	print(f"Port {args.port} is OPEN on {args.host}")
except  (socket.timeout, ConnectionRefusedError):
	print(f"Port {args.port} is CLOSED on {args.host}")
finally:
	s.close()