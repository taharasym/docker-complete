FROM node

WORKDIR /app

# changing the order of the copy means it won't
# have to download and install packages when the source code is changed
COPY package.json /add

RUN npm install

# so only the layers that changes only needs to run again, the other layers are cached
COPY . /app

EXPOSE 80

CMD [ "node","server.js" ]