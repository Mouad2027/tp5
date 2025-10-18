import entities.Product;
import entities.Category;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

public class ProductTest {

    private Product product;
    private Category category;

    @BeforeEach
    void setUp() {
        product = new Product();
        category = new Category("Électronique", "Produits électroniques");
    }

    @Test
    void testProductCreation() {
        product.setName("Smartphone");
        product.setPrice(599.99);
        product.setCategory(category);

        assertEquals("Smartphone", product.getName());
        assertEquals(599.99, product.getPrice());
        assertEquals(category, product.getCategory());
    }

    @Test
    void testProductToString() {
        product.setName("Laptop");
        product.setPrice(1299.99);
        product.setCategory(category);

        String expected = "Product{id=0, name='Laptop', price=1299.99, category=Électronique}";
        assertEquals(expected, product.toString());
    }

    @Test
    void testProductWithoutCategory() {
        product.setName("Produit sans catégorie");
        product.setPrice(99.99);

        assertEquals("Produit sans catégorie", product.getName());
        assertEquals(99.99, product.getPrice());
        assertNull(product.getCategory());
    }
}
