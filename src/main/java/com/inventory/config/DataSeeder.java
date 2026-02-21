package com.inventory.config;

import com.inventory.entity.Product;
import com.inventory.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    private final ProductRepository productRepository;

    public DataSeeder(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    @Override
    public void run(String... args) {
        if (productRepository.count() == 0) {

            productRepository.save(new Product("HP Laptop", "Electronics", 10, 55000,
                    "https://cdn.pixabay.com/photo/2014/05/02/21/50/home-office-336378_1280.jpg"));

            productRepository.save(new Product("Wireless Mouse", "Accessories", 25, 799,
                    "https://cdn.pixabay.com/photo/2016/02/19/11/19/mouse-1209816_1280.jpg"));

            productRepository.save(new Product("Mechanical Keyboard", "Accessories", 15, 3499,
                    "https://cdn.pixabay.com/photo/2017/03/10/23/20/keyboard-2136338_1280.jpg"));

            productRepository.save(new Product("Dell Monitor", "Electronics", 8, 12499,
                    "https://cdn.pixabay.com/photo/2016/11/29/06/17/monitor-1869231_1280.jpg"));

            productRepository.save(new Product("Office Chair", "Furniture", 5, 8999,
                    "https://cdn.pixabay.com/photo/2015/09/05/21/51/office-925806_1280.jpg"));

            productRepository.save(new Product("Table Lamp", "Lighting", 12, 1499,
                    "https://cdn.pixabay.com/photo/2016/10/19/12/48/desk-lamp-1755531_1280.jpg"));

            productRepository.save(new Product("Notebook", "Stationery", 50, 120,
                    "https://cdn.pixabay.com/photo/2015/01/08/18/27/notebook-593364_1280.jpg"));

            productRepository.save(new Product("Smartphone", "Electronics", 20, 29999,
                    "https://cdn.pixabay.com/photo/2016/11/29/12/54/phone-1869510_1280.jpg"));

            productRepository.save(new Product("Headphones", "Accessories", 30, 1999,
                    "https://cdn.pixabay.com/photo/2016/03/27/21/16/music-1283851_1280.jpg"));

            productRepository.save(new Product("Backpack", "Bags", 10, 2499,
                    "https://cdn.pixabay.com/photo/2017/02/06/15/39/backpack-2042167_1280.jpg"));

            System.out.println("✅ Sample products added successfully!");
        } else {
            System.out.println("🟢 Products already exist, skipping seeding.");
        }
    }
}
