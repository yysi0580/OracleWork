package _02_builder.builder;

public class SubwayBuilder {


	private int size;
	private String bread;
	private String extratopping;
	private boolean vegetable;
	private String cheese;
	private String source;
	
	
	
	



	@Override
	public String toString() {
		return "SubwayBuilder [size=" + size + ", bread=" + bread + ", extratopping=" + extratopping + ", vegetable="
				+ vegetable + ", cheese=" + cheese + ", source=" + source + "]";
	}



	public Subway build() {
		return new Subway(size,bread,extratopping,vegetable,cheese,source);
	}
	
}
