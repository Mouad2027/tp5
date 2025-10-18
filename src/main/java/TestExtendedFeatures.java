import dao.IDao;
import entities.Category;
import entities.Product;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import util.HibernateConfig;

public class TestExtendedFeatures {
    public static void main(String[] args) {
        ApplicationContext context = new AnnotationConfigApplicationContext(HibernateConfig.class);

        IDao<Product> productDao = context.getBean("productDaoImpl", IDao.class);
        IDao<Category> categoryDao = context.getBean("categoryDaoImpl", IDao.class);

        // Créer une catégorie
        Category category = new Category("Électronique", "Produits électroniques et informatiques");
        categoryDao.create(category);
        System.out.println("Catégorie créée : " + category.getName());

        // Créer des produits avec catégorie
        Product product1 = new Product("Smartphone", 599.99);
        product1.setCategory(category);
        productDao.create(product1);
        System.out.println("Produit 1 créé : " + product1.getName() + " - Catégorie : " + product1.getCategory().getName());

        Product product2 = new Product("Laptop", 1299.99);
        product2.setCategory(category);
        productDao.create(product2);
        System.out.println("Produit 2 créé : " + product2.getName() + " - Catégorie : " + product2.getCategory().getName());

        // Créer un produit sans catégorie
        Product product3 = new Product("Accessoire", 29.99);
        productDao.create(product3);
        System.out.println("Produit 3 créé : " + product3.getName() + " - Catégorie : " + (product3.getCategory() != null ? product3.getCategory().getName() : "Aucune"));

        // Lister tous les produits
        System.out.println("\n=== Liste de tous les produits ===");
        java.util.List<Product> allProducts = productDao.findAll();
        for (Product product : allProducts) {
            System.out.println(product);
        }

        // Lister toutes les catégories
        System.out.println("\n=== Liste de toutes les catégories ===");
        java.util.List<Category> allCategories = categoryDao.findAll();
        for (Category cat : allCategories) {
            System.out.println(cat);
        }

        System.out.println("\n✅ Test des fonctionnalités étendues terminé avec succès !");
    }
}
