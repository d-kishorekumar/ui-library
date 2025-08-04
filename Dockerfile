FROM node:18

#Create app directory

WORKDIR /story_book_ui

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package*.json ./

RUN npm install

#COPY tsconfig.json tsconfig.build.json tsconfig.build.esm.json src ./
COPY . .
#COPY tsconfig.json tsconfig.build.json src ./
#If you are building your code for production
RUN npm run build

#RUN apt-get update && apt-get install -y vim tzdata
RUN DEBIAN_FRONTEND=noninteractive TZ=Etc/UTC apt-get -y install tzdata
RUN echo "Asia/Calcutta" > /etc/timezone
RUN dpkg-reconfigure -f noninteractive tzdata

#Bundle app source
COPY . .

EXPOSE 5017
ENV TZ Asia/Calcutta
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

CMD [ "node", "./bin/www" ]