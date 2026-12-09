FROM docker.io/library/eclipse-temurin:17.0.21.1_2-jdk-alpine
VOLUME /tmp

#COPY ./target/extracted/dependencies/ ./
#COPY ./target/extracted/spring-boot-loader/ ./
#COPY ./target/extracted/application/ ./

#ENTRYPOINT ["java", "org.springframework.boot.loader.launch.JarLauncher"]
COPY ./target/*.jar tng-key-sync.jar
# -XX:-UseBASE64Intrinsics: defense-in-depth against Java4Shell (CVE-2026-114938)
ENTRYPOINT ["java", "-XX:-UseBASE64Intrinsics", "-jar", "tng-key-sync.jar"]