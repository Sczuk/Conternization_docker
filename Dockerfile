#here the docker take the base image of maven to compile the project
FROM maven:3.8.8-eclipse-temurin-21-alpine AS build

#copy the diretory/files of my local project, to this new conteiner
COPY src /app/src
COPY pom.xml /app

#select the diretory
WORKDIR /app

# run the comand of the maven, to install the dependencies and creat the .jar of project
RUN mvn clean install

#Take the image of JDK
FROM eclipse-temurin:21-jdk

#copy just the .jar of project, and put in app.jar inside container
COPY --from=build /app/target/*.jar /app/app.jar

#select the diretory
WORKDIR /app

#writes this comands when the container its already running
CMD ["java","-jar","app.jar"]
