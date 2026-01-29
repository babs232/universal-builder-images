FROM registry.access.redhat.com/ubi9/openjdk-25:latest
LABEL maintainer="Biswajyoti Chowdhury <biswajyoti@outlook.in>"
USER root
## download unzip
RUN microdnf install -y --nodocs unzip && microdnf clean all
## download maven
ARG MAVEN_VERSION=3.9.6
ARG USER_HOME_DIR="/home/user"
ARG MAVEN_SHA=ce6b8f1f5f2f94f48e4f5d1e3c4f6e8f8e8f9e6f7a1b2c3d4e5f6a7b8c9d0e1
RUN curl -fsSL https://archive.apache.org/dist/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.zip -o /tmp/maven.zip \
    && echo "${MAVEN_SHA}  /tmp/maven.zip" | sha256sum -c - \
    && unzip /tmp/maven.zip -d /opt \
    && rm /tmp/maven.zip \
    && ln -s /opt/apache-maven-${MAVEN_VERSION} /opt/maven \
    && chown -R user:user /opt/apache-maven-${MAVEN_VERSION}
ENV MAVEN_HOME=/opt/maven
ENV PATH=${MAVEN_HOME}/bin:${PATH}
