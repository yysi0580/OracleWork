package _04_notIsp;

class Sedan implements Car {//필요없다해도 적어두지 않으면 오류

	@Override
	public void drive() {System.out.println("운행중");}
	@Override
	public void turnLeft() {System.out.println("좌회전");}
	@Override
	public void turnRight() {System.out.println("우회전");}
	@Override
	public void stop() {System.out.println("정지");}
	@Override
	public void water() {}
	@Override
	public void patientTransport() {}
	@Override
	public void siren() {}
	
}

class FireEngine implements Car{

	@Override
	public void drive() {System.out.println("운행중");}
	@Override
	public void turnLeft() {System.out.println("좌회전");}
	@Override
	public void turnRight() {System.out.println("우회전");}
	@Override
	public void stop() {System.out.println("정지");}
	@Override
	public void water() {System.out.println("물을 뿌립니다");}
	@Override
	public void patientTransport() {}
	@Override
	public void siren() {System.out.println("삐요삐요");}
	
}



public class CarRun {

	public static void main(String[] args) {
		

	}

}
