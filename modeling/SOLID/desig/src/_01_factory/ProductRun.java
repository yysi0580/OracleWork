package _01_factory;

public class ProductRun {

	public static void main(String[] args) {
		Product p = ProductFactory.getInstance("tv");
		System.out.println(p);
		Product p = ProductFactory.getInstance("computer");
		System.out.println(p);
		System.out.println(Calender.getInstance().getClass());
		System.out.println(Calender.getInstance().getClass());
	}

}
