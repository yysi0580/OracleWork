package _02_builder.builder;

public class Subway {
	private int size;
	private String bread;
	private String extratopping;
	private boolean vegetable;
	private String cheese;
	private String source;
	
	
	public String getSource() {
		return source;
	}
	public void setSource(String source) {
		this.source = source;
	}

	public void setSize(int size) {
		this.size = size;
	}
	public String getBread() {
		return bread;
	}
	public void setBread(String bread) {
		this.bread = bread;
	}
	public String getExtratopping() {
		return extratopping;
	}
	public void setExtratopping(String extratopping) {
		this.extratopping = extratopping;
	}
	public boolean isVegetable() {
		return vegetable;
	}
	public void setVegetable(boolean vegetable) {
		this.vegetable = vegetable;
	}
	public String getCheese() {
		return cheese;
	}
	public void setCheese(String cheese) {
		this.cheese = cheese;
	}
	@Override
	public String toString() {
		return "Subway [size=" + size + ", bread=" + bread + ", extratopping=" + extratopping + ", vegetable="
				+ vegetable + ", cheese=" + cheese + ", source=" + source + "]";
	}
	public Subway(int size, String bread, String extratopping, boolean vegetable, String cheese, String source) {
		super();
		this.size = size;
		this.bread = bread;
		this.extratopping = extratopping;
		this.vegetable = vegetable;
		this.cheese = cheese;
		this.source = source;
	}
	public Subway() {
		// TODO Auto-generated constructor stub
	}
	
	
}

