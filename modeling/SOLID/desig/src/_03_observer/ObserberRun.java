package _03_observer;

public class ObserberRun {

	public static void main(String[] args) {
		// 발행자 등록(누구에게 알려줄 것인지)
		Subject subject = new ConcreteSubject();
		
		//발행자를 구독할 관찰자를 리스트에 등록
		ObserverA oa = new ObserverA();
		ObserverA ob = new ObserverA();
		
		subject.registerObserver(oa);
		subject.registerObserver(ob);
		
		subject.notifyObserver();
		
		subject.removeObserver(Ob);
	}

}
