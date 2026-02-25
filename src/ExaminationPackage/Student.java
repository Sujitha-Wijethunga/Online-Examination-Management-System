package ExaminationPackage;

public class Student {
	
	private int id;
	private String name;
	private String email;
	private String phone;
	private String userName;
	private String passWord;
	
	public Student(int id, String name, String email, String phone, String userName, String passWord) {
		
		this.id = id;
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.userName = userName;
		this.passWord = passWord;
	}

	
	public int getId() {
		return id;
	}


	public String getName() {
		return name;
	}

	public String getEmail() {
		return email;
	}


	public String getPhone() {
		return phone;
	}


	public String getUserName() {
		return userName;
	}


	public String getPassWord() {
		return passWord;
	}

}
