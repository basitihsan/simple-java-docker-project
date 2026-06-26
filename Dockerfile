#Pull the base image which gives all required tools and libraries

FROM eclipse-temurin:17-jdk-alpine

#Create a directory where you store your project

WORKDIR /app

#Now, copy the src code which in your host copy that code from host to container

COPY src/Main.java /app/Main.java

# Compile the Java code
RUN javac Main.java

#Run the Java application when the container starts
CMD ["java", "Main"]
