#!/bin/bash
set -e

# Create directories
mkdir -p src/main/java/com/booklibrary/{models,repositories,services,controllers}
mkdir -p src/main/resources
mkdir -p src/test/java/com/booklibrary

# Create main app
cat > src/main/java/com/booklibrary/BookLibraryApplication.java <<EOL
package com.booklibrary;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class BookLibraryApplication {
    public static void main(String[] args) {
        SpringApplication.run(BookLibraryApplication.class, args);
    }
}
EOL

# Create application.properties
cat > src/main/resources/application.properties <<EOL
spring.datasource.url=jdbc:postgresql://localhost:5432/bookdb
spring.datasource.username=bookuser
spring.datasource.password=testpass123
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.application.name=booklibrary
EOL

# Create test class
cat > src/test/java/com/booklibrary/BookLibraryApplicationTests.java <<EOL
package com.booklibrary;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class BookLibraryApplicationTests {

    @Test
    void contextLoads() {
    }

}
EOL

echo "Bootstrap complete! You can now add models, repositories, services, and controllers."
