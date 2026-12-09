FROM gradle:9.9.3-jdk21-noble AS build

WORKDIR /app

COPY . .

RUN gradle build --no-daemon

FROM azul-zulu:21-jdk-debian13

WORKDIR /app

COPY --from=build /app/build/libs/*.jar /app/notificacao.jar

EXPOSE 8082

CMD ["java", "-jar", "/app/notificacao.jar"]

