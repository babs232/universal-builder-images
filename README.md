# universal-builder-images

A collection of Docker builder images optimized for multi-stage builds in containerized Java applications. These lightweight builder images can be used in the early stages of Docker multi-stage builds to compile and package applications efficiently.

## Overview

This project provides pre-configured Docker images with various Java build tools and their dependencies. Each image is based on Red Hat's Universal Base Image (UBI) 9 with OpenJDK 25, ensuring security, stability, and long-term support.

## Available Images

### 1. **java-builder-gradle** (`java-builder-gradle.dockerfile`)
A builder image for Gradle-based Java projects.

**Includes:**
- OpenJDK 25
- Gradle 9.3.0
- Essential build utilities (unzip, zip, git)

**Use case:** Building Java applications that use Gradle as their build tool.

### 2. **java-builder-gradle-aws** (`java-builder-gradle-aws.dockerfile`)
A builder image for Gradle-based Java projects with AWS integration.

**Includes:**
- OpenJDK 25
- Gradle (latest via SDKMAN)
- AWS CLI v2
- SDKMAN for dependency management

**Use case:** Building Java applications with Gradle that need to interact with AWS services (e.g., uploading artifacts to S3, pulling from AWS CodeArtifact).

### 3. **java-builder-maven** (`java-builder-maven.dockerfile`)
A builder image for Maven-based Java projects.

**Includes:**
- OpenJDK 25
- Maven 3.9.6 (with SHA256 verification)
- Essential build utilities (unzip)

**Use case:** Building Java applications that use Maven as their build tool.

## Usage

These images are designed to be used as builder stages in Docker multi-stage builds. Here's an example:

```dockerfile
# Multi-stage build using java-builder-gradle
FROM <your-registry>/java-builder-gradle AS builder
WORKDIR /app
COPY . .
RUN gradle build

# Final stage
FROM registry.access.redhat.com/ubi9/openjdk-25:latest
COPY --from=builder /app/build/libs/*.jar /app/
CMD ["java", "-jar", "/app/app.jar"]
```

## Building the Images

To build any of the images locally:

```bash
# Build Gradle builder image
docker build -f java-builder-gradle.dockerfile -t java-builder-gradle:latest .

# Build Gradle + AWS builder image
docker build -f java-builder-gradle-aws.dockerfile -t java-builder-gradle-aws:latest .

# Build Maven builder image
docker build -f java-builder-maven.dockerfile -t java-builder-maven:latest .
```

## Base Image

All images use the following base:
- **Source:** `registry.access.redhat.com/ubi9/openjdk-25:latest`
- **Benefits:** 
  - Based on RHEL 9 for stability and security
  - LTS Java version (OpenJDK 25)
  - Minimal attack surface
  - Regular security updates

## Security

- All images run as non-root user (UID 1001) in their final state
- SHA256 verification is used for critical dependencies (e.g., Maven)
- Minimal image layers to reduce build complexity
- Built on trusted Red Hat base images

## License

See [LICENSE](LICENSE) for details.

## Maintainer

**Biswajyoti Chowdhury** - [biswajyoti@outlook.in](mailto:biswajyoti@outlook.in)

## Contributing

Contributions are welcome! Feel free to submit issues or pull requests for improvements.
