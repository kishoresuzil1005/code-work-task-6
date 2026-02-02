# ---------- Build stage ----------
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Copy pom and source
COPY pom.xml .
COPY src ./src
COPY WebContent ./WebContent

# Build WAR
RUN mvn clean package -DskipTests

# ---------- Runtime stage ----------
FROM tomcat:9.0-jdk17-temurin

# Remove default apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR to Tomcat
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Expose port (Cloud Run uses 8080)
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
