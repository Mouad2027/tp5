import dao.IDao;
import entities.Category;
import entities.Product;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;
import org.springframework.transaction.annotation.Transactional;

import static org.junit.jupiter.api.Assertions.*;

@SpringJUnitConfig(TestConfig.class)
@Transactional
public class ProductDaoIntegrationTest {

    @Autowired
    @Qualifier("productDaoImpl")
    private IDao<Product> productDao;

    @Autowired
    @Qualifier("categoryDaoImpl")
    private IDao<Category> categoryDao;

    private Category category;
    private Product product;

    @BeforeEach
    void setUp() {
        category = new Category("Test Category", "Description for test");
        categoryDao.create(category);

        product = new Product("Test Product", 99.99);
        product.setCategory(category);
    }

    @Test
    void testCreateProduct() {
        boolean result = productDao.create(product);
        
        assertTrue(result);
        assertTrue(product.getId() > 0);
    }

    @Test
    void testFindProductById() {
        productDao.create(product);
        int productId = product.getId();

        Product foundProduct = productDao.findById(productId);

        assertNotNull(foundProduct);
        assertEquals(product.getName(), foundProduct.getName());
        assertEquals(product.getPrice(), foundProduct.getPrice());
        assertEquals(product.getCategory().getId(), foundProduct.getCategory().getId());
    }

    @Test
    void testUpdateProduct() {
        productDao.create(product);
        int productId = product.getId();

        product.setName("Updated Product");
        product.setPrice(149.99);
        boolean result = productDao.update(product);

        assertTrue(result);

        Product updatedProduct = productDao.findById(productId);
        assertEquals("Updated Product", updatedProduct.getName());
        assertEquals(149.99, updatedProduct.getPrice());
    }

    @Test
    void testDeleteProduct() {
        productDao.create(product);
        int productId = product.getId();

        boolean result = productDao.delete(product);
        assertTrue(result);

        Product deletedProduct = productDao.findById(productId);
        assertNull(deletedProduct);
    }

    @Test
    void testFindAllProducts() {
        productDao.create(product);
        
        Product product2 = new Product("Another Product", 199.99);
        product2.setCategory(category);
        productDao.create(product2);

        java.util.List<Product> products = productDao.findAll();
        assertTrue(products.size() >= 2);
    }
}
