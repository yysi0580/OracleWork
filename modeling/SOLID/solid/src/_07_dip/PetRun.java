package _07_dip;

import _06_notDip.Pet;

class Pat{
	PetInterface petInter;
	public void play() {
		
	}
}

class Cat implements PetInterface{

	@Override
	public String toString() {
		return "고양이";
	}
	
}
class Dog implements PetInterface{

	@Override
	public String toString() {
		return "강아지";
	}
	
}

class hamster implements PetInterface{

	@Override
	public String toString() {
		return "햄스터";
	}
	
}

public class PetRun {

	public static void main(String[] args) {
		Pet pet = new Pet();
		//pet.play();

	}

}
