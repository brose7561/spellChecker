FROM eclipse-temurin:17-jre-jammy


ENV LT_VERSION=6.5

# Install dependencies and download LanguageTool
RUN apt-get update && apt-get install -y curl unzip && \
    curl -L -o /tmp/lt.zip https://languagetool.org/download/LanguageTool-${LT_VERSION}.zip && \
    unzip /tmp/lt.zip -d /opt && \
    mv /opt/LanguageTool-${LT_VERSION} /opt/languagetool && \
    rm /tmp/lt.zip && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/languagetool

EXPOSE 8081

CMD ["java", "-cp", "languagetool-server.jar:libs/*", "org.languagetool.server.HTTPServer", "--port", "8081", "--allow-origin", "*", "--public"]


HEALTHCHECK --interval=30s --timeout=5s --retries=3 CMD curl -f http://localhost:8081/v2 || exit 1
