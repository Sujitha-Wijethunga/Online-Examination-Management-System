package ExaminationPackage;

public class TicketModel {
	private int id;
	 private String student_name;
	 private String student_id;
	 private String faculty;
	 private String contact_number;
	 private String category;
	 private String subject;
	 private String message;
	 
	

	public TicketModel(int id, String student_name, String student_id, String faculty, String contact_number,
			String category, String subject, String message) {
		super();
		this.id = id;
		this.student_name = student_name;
		this.student_id = student_id;
		this.faculty = faculty;
		this.contact_number = contact_number;
		this.category = category;
		this.subject = subject;
		this.message = message;
	}



	public int getId() {
		return id;
	}



	public void setId(int id) {
		this.id = id;
	}



	public String getStudent_name() {
		return student_name;
	}



	public void setStudent_name(String student_name) {
		this.student_name = student_name;
	}



	public String getStudent_id() {
		return student_id;
	}



	public void setStudent_id(String student_id) {
		this.student_id = student_id;
	}



	public String getFaculty() {
		return faculty;
	}



	public void setFaculty(String faculty) {
		this.faculty = faculty;
	}



	public String getContact_number() {
		return contact_number;
	}



	public void setContact_number(String contact_number) {
		this.contact_number = contact_number;
	}



	public String getCategory() {
		return category;
	}



	public void setCategory(String category) {
		this.category = category;
	}



	public String getSubject() {
		return subject;
	}



	public void setSubject(String subject) {
		this.subject = subject;
	}



	public String getMessage() {
		return message;
	}



	public void setMessage(String message) {
		this.message = message;
	}

	


}
