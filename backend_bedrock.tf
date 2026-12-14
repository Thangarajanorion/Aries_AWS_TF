pip3 install --user awscurl >/dev/null 2>&1
EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com
~/.local/bin/awscurl --service aoss --region us-east-2 "$EP/aep-demo-aries-kb-idx/_count"
~/.local/bin/awscurl --service aoss --region us-east-2 "$EP/aries-incidents-idx/_count"
