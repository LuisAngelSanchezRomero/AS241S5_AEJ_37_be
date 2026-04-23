# Multi-stage build - Compilar dentro del contenedor
FROM eclipse-temurin:17-jdk-alpine AS builder

# Instalar Maven
RUN apk add --no-cache maven

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración Maven
COPY pom.xml .
COPY mvnw .
COPY .mvn .mvn

# Copiar código fuente
COPY src src

# Compilar la aplicación
RUN chmod +x mvnw && ./mvnw clean package -DskipTests

# Etapa final - Solo runtime
FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

# Copiar JAR desde la etapa de build
COPY --from=builder /app/target/*.jar app.jar

# Exponer puerto
EXPOSE 8082

# Ejecutar aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]