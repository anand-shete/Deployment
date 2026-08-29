FROM node:lts-alpine3.19

# creates custom work directory inside the container 
WORKDIR /app

COPY package*.json .       

RUN npm install 

# copy all files from host dir to workdir inside docker image
COPY . .

EXPOSE 3000

CMD ["npm" ,"run" ,"dev" ]