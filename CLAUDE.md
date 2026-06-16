# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a JBoss EAP 6.4 (Enterprise Application Platform) project. JBoss EAP 6.4 is based on the WildFly (formerly JBoss AS) application server and supports Java EE 6 specifications.

## Project Structure

*Note: This repository appears to be newly initialized. The structure below will be updated as the project develops.*

Expected structure for a JBoss EAP 6.4 project:
- `src/main/java` - Java source files
- `src/main/resources` - Configuration files and resources
- `src/main/webapp` - Web application files (JSP, HTML, CSS, JS)
- `src/main/webapp/WEB-INF` - Deployment descriptors (web.xml, jboss-web.xml)
- `src/test/java` - Test source files
- `target/` - Build output directory (generated)

## Build and Deployment

JBoss EAP 6.4 projects typically use Maven for build management:

```bash
# Build the project
mvn clean install

# Build without running tests
mvn clean install -DskipTests

# Run tests only
mvn test

# Run a specific test
mvn test -Dtest=YourTestClass

# Package as WAR/EAR
mvn package
```

## Running the Application

JBoss EAP 6.4 server commands (assuming JBOSS_HOME is set):

```bash
# Start server in standalone mode
$JBOSS_HOME/bin/standalone.sh          # Linux/Mac
%JBOSS_HOME%\bin\standalone.bat        # Windows

# Start with specific configuration
$JBOSS_HOME/bin/standalone.sh -c standalone-full.xml

# Deploy application (copy WAR/EAR to deployments)
cp target/yourapp.war $JBOSS_HOME/standalone/deployments/

# Or use Maven plugin
mvn jboss-as:deploy
mvn jboss-as:undeploy
mvn jboss-as:redeploy
```

## Key Configuration Files

- `pom.xml` - Maven build configuration with dependencies
- `src/main/webapp/WEB-INF/web.xml` - Web application deployment descriptor
- `src/main/webapp/WEB-INF/jboss-web.xml` - JBoss-specific web configuration
- `src/main/webapp/WEB-INF/jboss-deployment-structure.xml` - Module dependencies
- `src/main/resources/META-INF/persistence.xml` - JPA configuration (if using JPA)

## Java EE 6 Specifications

JBoss EAP 6.4 supports:
- Servlet 3.0
- JSF 2.1
- JPA 2.0
- EJB 3.1
- CDI 1.0
- JAX-RS 1.1
- JAX-WS 2.2

## Important Notes

- JBoss EAP 6.4 uses JBoss Modules for classloading, not traditional parent-first classloading
- Module dependencies must be declared in `jboss-deployment-structure.xml` when needed
- Default Java EE APIs are provided by the server; mark as "provided" scope in Maven
- Server runs on port 8080 by default (HTTP) and 9990 (management)
