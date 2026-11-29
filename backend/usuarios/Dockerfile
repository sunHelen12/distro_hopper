# ---------- Estágio 1: build ----------
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copia só o pom primeiro e baixa as dependências.
# Como essa camada só muda quando o pom muda, o Docker reaproveita
# o cache e não baixa tudo de novo a cada alteração no código.
COPY pom.xml .
RUN mvn dependency:go-offline

# Agora copia o código e gera o .jar executável
COPY src ./src
RUN mvn package -DskipTests

# ---------- Estágio 2: execução ----------
# Imagem final só com o JRE (sem Maven nem código-fonte): menor e mais segura
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

EXPOSE 3000
CMD ["java", "-jar", "app.jar"]
