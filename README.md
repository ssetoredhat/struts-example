# JSF Sample Application for JBoss EAP 8.1

This is a sample Jakarta Faces (JSF) 4.0 application that runs on JBoss EAP 8.1 and can be packaged as a bootable JAR.

## Migration from Struts to JSF

This application was migrated from Struts 1.2.9 to Jakarta Faces 4.0 (JSF) to be compatible with JBoss EAP 8.1.

### Key Changes

- **Framework**: Migrated from Struts 1.2.9 to Jakarta Faces 4.0
- **Java Version**: Updated from Java 8 to Java 21
- **Jakarta EE**: Updated to Jakarta EE 10 specifications
- **View Technology**: Converted JSP to Facelets (XHTML)
- **Managed Beans**: Using CDI @Named beans instead of Struts Actions
- **Validation**: Using Jakarta Bean Validation instead of Struts validation

## Prerequisites

- JDK 21 or later
- Maven 3.8 or later
- Access to Red Hat Maven repositories (for EAP artifacts)

## Building the Application

### Standard WAR build

```bash
mvn clean package
```

This creates `target/jsf-sample.war`

### Bootable JAR build

To build as a bootable JAR that includes the JBoss EAP server:

```bash
mvn clean package -Pbootable-jar
```

This creates `target/jsf-sample-bootable.jar`

### Provisioned server build

To provision a server with your application:

```bash
mvn clean package -Pprovisioned-server
```

## Running the Application

### Bootable JAR

Run the bootable JAR directly:

```bash
java -jar target/jsf-sample-bootable.jar
```

The application will be available at: http://localhost:8080/

### Traditional Deployment

Deploy the WAR file to a JBoss EAP 8.1 server:

```bash
cp target/jsf-sample.war $JBOSS_HOME/standalone/deployments/
```

Or use the WildFly Maven plugin:

```bash
mvn wildfly:deploy
```

## Application Features

- User registration form with validation
- Jakarta Faces 4.0 (JSF) with Facelets
- CDI (Contexts and Dependency Injection)
- Jakarta Bean Validation
- Modern Jakarta EE 10 specifications

## Project Structure

```
src/main/java/com/example/jsf/bean/
  └── UserBean.java                 # JSF Managed Bean with CDI

src/main/webapp/
  ├── index.xhtml                   # Home page
  ├── register.xhtml                # User registration form
  ├── success.xhtml                 # Registration success page
  └── WEB-INF/
      ├── web.xml                   # Web application descriptor
      └── beans.xml                 # CDI configuration
```

## Technology Stack

- Jakarta EE 10
- Jakarta Faces 4.0 (JSF)
- Jakarta CDI 4.0
- Jakarta Bean Validation 3.0
- JBoss EAP 8.1
- Java 21

## License

This is a sample application for demonstration purposes.
