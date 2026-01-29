FROM registry.access.redhat.com/ubi9/openjdk-25:latest
LABEL maintainer="Biswajyoti Chowdhury <biswajyoti@outlook.in>"
USER root

## download unzip
RUN microdnf install -y --nodocs zip unzip git && microdnf clean all

RUN curl -sLo /tmp/gradle.zip https://services.gradle.org/distributions/gradle-9.3.0-bin.zip && \
    unzip /tmp/gradle.zip -d /opt && \
    mv /opt/gradle-9.3.0 /opt/gradle && \
    ln -s /opt/gradle/bin/gradle /usr/bin/gradle && \
    rm /tmp/gradle.zip

RUN java -version && \
    gradle -v