##stage 1: build
#FROM maven:3.9.10-amazoncorretto-17 AS build
#
#WORKDIR /app
#COPY pom.xml .
#COPY src ./src
#
#RUN mvn package -DskipTests
#
##stage 2: create image
#FROM amazoncorretto:17.0.15
#
#WORKDIR /app
#COPY --from=build /app/target/*.jar app.jar
#
#ENTRYPOINT ["java", "-jar", "app.jar"]

# Stage 1: Build với Maven
FROM maven:3.9.10-amazoncorretto-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Runtime image
FROM amazoncorretto:17.0.15

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
