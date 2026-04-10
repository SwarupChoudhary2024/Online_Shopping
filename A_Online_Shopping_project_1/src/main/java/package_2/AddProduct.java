package package_2;

public class AddProduct {
    private String name;
    private String type;  // Added Product Type
    private String category;
    private double mrp;  
    private double price;
    private int discount;
    private String imageUrl; // Updated to match JSP form
    
    // Default Constructor
    public AddProduct() {
        super();
    }

    // Parameterized Constructor
    public AddProduct(String name, String type, String category, double mrp, double price, int discount, String imageUrl) {
        this.name = name;
        this.type = type;
        this.category = category;
        this.mrp = mrp;
        this.price = price;
        this.discount = discount;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }

    public String getType() { 
        return type; 
    }
    
    public void setType(String type) { 
        this.type = type; 
    }

    public String getCategory() {
        return category;
    }
    
    public void setCategory(String category) {
        this.category = category;
    }

    public double getMrp() {
        return mrp;
    }
    
    public void setMrp(double mrp) {
        this.mrp = mrp;
    }

    public double getPrice() {
        return price;
    }
    
    public void setPrice(double price) {
        this.price = price;
    }

    public int getDiscount() {
        return discount;
    }
    
    public void setDiscount(int discount) {
        this.discount = discount;
    }

    public String getImageUrl() {
        return imageUrl;
    }
    
    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    // toString Method for Debugging
    @Override
    public String toString() {
        return "AddProduct [name=" + name + ", type=" + type + ", category=" + category + ", mrp=" + mrp + 
               ", price=" + price + ", discount=" + discount + ", imageUrl=" + imageUrl + "]";
    }
}
