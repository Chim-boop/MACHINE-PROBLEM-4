package MP4.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class Product implements Serializable {

    private String id;
    private String name;
    private String category;
    private double price;
    private int stock;

    public Product() {
    }

    public Product(String id, String name, String category, double price, int stock) {
        this.id = id;
        this.name = name;
        this.category = category;
        this.price = price;
        this.stock = stock;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public static List<Product> getSampleProducts() {
        List<Product> products = new ArrayList<>();
        products.add(new Product("P01", "Mechanical Keyboard", "Electronics", 3499.00, 10));
        products.add(new Product("P02", "Wireless Mouse", "Electronics", 1299.00, 18));
        products.add(new Product("P03", "Insulated Tumbler", "Lifestyle", 850.00, 14));
        products.add(new Product("P04", "A5 Grid Notebook", "Stationery", 320.00, 25));
        products.add(new Product("P05", "Desk Lamp", "Home Office", 1590.00, 6));
        return products;
    }

    public static Product findById(String id) {
        if (id == null) {
            return null;
        }
        for (Product p : getSampleProducts()) {
            if (p.getId().equals(id)) {
                return p;
            }
        }
        return null;
    }
}
