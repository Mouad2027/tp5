import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.ComponentScan;

@SpringBootApplication
@ComponentScan(basePackages = {"controllers", "metier", "dao", "util"})
public class SimpleWebApp {
    
    public static void main(String[] args) {
        SpringApplication.run(SimpleWebApp.class, args);
    }
}
