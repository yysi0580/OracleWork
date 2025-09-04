package _01_factory;

public class ProductFactory {
	Product getInstance(String name) {
		Product product = new Product();
		
		if(name.equalsIgcoreCase("Tv")) {
			product.setName(name);
			product.setPrice(200);
		} else if (name.equalsIgnoreCase("comouter")) {
		product.setName(name);
		product.setPrice(100);
		}
	return product;
	}
}
	

