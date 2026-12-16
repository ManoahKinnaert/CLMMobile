# add package dependencies
apk add git gcc python3-dev py3-pip musl-dev zlib-dev jpeg-dev py3-gevent
# upgrade pip to latest version
python3 -m pip install --upgrade pip
# install as a python package
python3 -m pip install git+https://github.com/ManoahKinnaert/CLMMobile.git
# create .profile file 
touch ~/.profile
echo "export ENV='$HOME/.ashrc'" > ~/.profile
# write timer command to .ashrc
echo "alias timer='python3 -m CLMMobile'" > ~/.ashrc
# write an update command to .ashrc
echo "alias update='curl -fsSL https://raw.githubusercontent.com/ManoahKinnaert/CLMMobile/main/update_ish.sh | ash'" >> ~/.ashrc
source ~/.ashrc
