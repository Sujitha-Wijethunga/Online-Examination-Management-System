package onlineexamination;

import java.sql.Date;
import java.sql.Time;




public class Exammodel {
	
	private int id;
	private String course;
	private String subjectcode;
	private String subject;
	private Date date;
	private Time starttime;
	private Time endtime;
	private String location;
	private String instructor;
	private String examtype;
	private String batch;
	
	


	public Exammodel(int id,String course, String subjectcode, String subject, Date date, Time starttime,
			Time endtime, String location, String instructor, String examtype, String batch) {
		super();
		this.id=id;
		this.course = course;
		this.subjectcode = subjectcode;
		this.subject = subject;
		this.date = date;
		this.starttime = starttime;
		this.endtime = endtime;
		this.location = location;
		this.instructor = instructor;
		this.examtype = examtype;
		this.batch = batch;
	}
	

	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}
	
	
	public String getCourse() {
		return course;
	}
	public void setCourse(String course) {
		this.course = course;
	}
	
	public String getSubjectcode() {
		return subjectcode;
	}
	public void setSubjectcode(String subjectcode) {
		this.subjectcode = subjectcode;
	}
	
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public Date getDate() {
		return date;
	}
	public void setDate(Date date) {
		this.date = date;
	}
	public Time getStarttime() {
		return starttime;
	}
	public void setStarttime(Time starttime) {
		this.starttime = starttime;
	}
	public Time getEndtime() {
		return endtime;
	}
	public void setEndtime(Time endtime) {
		this.endtime = endtime;
	}
	public String getLocation() {
		return location;
	}
	public void setLocation(String location) {
		this.location = location;
	}
	public String getInstructor() {
		return instructor;
	}
	public void setInstructor(String instructor) {
		this.instructor = instructor;
	}
	public String getExamtype() {
		return examtype;
	}
	public void setExamtype(String examtype) {
		this.examtype = examtype;
	}
	public String getBatch() {
		return batch;
	}
	public void setBatch(String batch) {
		this.batch = batch;
	}
	

}
