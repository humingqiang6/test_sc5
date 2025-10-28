import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class SpringController_1234 {

    @GetMapping("/hello")
    public String getHello() {
        return "Hello, World!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "{\"message\": \"Sample data from Spring Boot API\"}";
    }

    public static void main(String[] args) {
        SpringApplication.run(SpringController_1234.class, args);
    }
}