# Etapa 1: Construcción (Build) usando Java 21
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copiar el archivo pom.xml y descargar dependencias
COPY pom.xml .
RUN mvn dependency:go-offline

# Copiar el código fuente
COPY src ./src

# Empaquetar la aplicación ignorando los tests para un despliegue más rápido
RUN mvn clean package -DskipTests

# Etapa 2: Ejecución (Run) usando Java 21
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# Copiar el archivo .jar generado en la etapa 1
COPY --from=build /app/target/*.jar app.jar

# Exponer el puerto que usa Spring Boot por defecto
EXPOSE 8080

# Comando para iniciar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]