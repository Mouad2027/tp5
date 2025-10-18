import entities.Category;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

public class CategoryTest {

    private Category category;

    @BeforeEach
    void setUp() {
        category = new Category();
    }

    @Test
    void testCategoryCreation() {
        category.setName("Informatique");
        category.setDescription("Produits informatiques et électroniques");

        assertEquals("Informatique", category.getName());
        assertEquals("Produits informatiques et électroniques", category.getDescription());
    }

    @Test
    void testCategoryConstructor() {
        Category newCategory = new Category("Vêtements", "Vêtements et accessoires");

        assertEquals("Vêtements", newCategory.getName());
        assertEquals("Vêtements et accessoires", newCategory.getDescription());
    }

    @Test
    void testCategoryToString() {
        category.setName("Livres");
        category.setDescription("Livres et publications");

        String expected = "Category{id=0, name='Livres', description='Livres et publications'}";
        assertEquals(expected, category.toString());
    }
}
