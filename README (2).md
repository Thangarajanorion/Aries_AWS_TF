python3 -c "import socket; print(socket.gethostbyname(socket.gethostname()))"

python3 -c "import socket; print(socket.gethostbyname_ex('0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com'))"

python3 -m py_compile create_index.py && echo "Script OK"

python3 create_index.py
