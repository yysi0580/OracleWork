package _05_isp;

class Sedan implements Car {//필요없다해도 적어두지 않으면 오류

	@Override
	public void drive() {System.out.println("운행중");}
	@Override
	public void turnLeft() {System.out.println("좌회전");}
	@Override
	public void turnRight() {System.out.println("우회전");}
	@Override
	public void stop() {System.out.println("정지");}
	public void water() {}
	public void patientTransport() {}
	public void siren() {}
}

class FireEngine implements Car, FireCar{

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

}

class Ambulance implements AmbulanceCar{

	@Override
	public void drive() {System.out.println("운행중");}
	@Override
	public void turnLeft() {System.out.println("좌회전");}
	@Override
	public void turnRight() {System.out.println("우회전");}
	@Override
	public void stop() {System.out.println("정지");}
	@Override
	public void PatentTransport() {}

}
public class CarRun {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

	}

}