FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /TodoApp
COPY ./pom.xml ./pom.xml
RUN mvn dependency:go-offline

COPY src ./src
RUN mvn package -DskipTests

FROM eclipse-temurin:21-jre AS runner
LABEL authors="chandnibhatia"
COPY --from=build /TodoApp/target/*.jar todoapp.jar

ENTRYPOINT ["java","-jar","todoapp.jar"]
