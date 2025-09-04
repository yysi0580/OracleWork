package _02_builder.constructor;

public class SubwayRun {

	public static void main(String[] args) {
		Subway menu1 = new Subway(0, "허니오트", null, false, null, null);
		

		Subway menu2 = new Subway(0, "플랫브레드", null, false, null, null);
		menu1.setSize(15);
		menu1.setBread("허니오트");
		menu1.setCheese("모짜렐라");
		menu1.setExtratopping("아보카도");
		menu1.setSource("핫칠리");
		menu1.setVegetable(false);
		
		
	}

}
