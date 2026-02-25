package ExaminationPakage;

public class ExamModel {
	
	private int studentid;
	private String fullname;
	private String email;
	private int year;
	private String semester;
	private String course;
	private int phonenumber;
	
	
	public ExamModel(int studentid, String fullname, String email, int year, String semester, String course,
			int phonenumber) {
		super();
		this.studentid = studentid;
		this.fullname = fullname;
		this.email = email;
		this.year = year;
		this.semester = semester;
		this.course = course;
		this.phonenumber = phonenumber;
	}


	public int getStudentid() {
		return studentid;
	}


	public void setStudentid(int studentid) {
		this.studentid = studentid;
	}


	public String getFullname() {
		return fullname;
	}


	public void setFullname(String fullname) {
		this.fullname = fullname;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public int getYear() {
		return year;
	}


	public void setYear(int year) {
		this.year = year;
	}


	public String getSemester() {
		return semester;
	}


	public void setSemester(String semester) {
		this.semester = semester;
	}


	public String getCourse() {
		return course;
	}


	public void setCourse(String course) {
		this.course = course;
	}


	public int getPhonenumber() {
		return phonenumber;
	}


	public void setPhonenumber(int phonenumber) {
		this.phonenumber = phonenumber;
	}
	
	
	
}
