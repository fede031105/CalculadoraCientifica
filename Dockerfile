# Etapa 1: Construcción
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copiar el pom.xml que está en la raíz
COPY pom.xml .

# NOTA: Según tu imagen image_cb7dde.png, el código está en cientifica/cientifica/src
# Copiamos la carpeta completa para que Maven encuentre los archivos
COPY cientifica/cientifica/src ./src

# Empaquetar
RUN mvn clean package -DskipTests

# Etapa 2: Ejecución
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# El archivo .jar se genera dentro de target/
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]