package QuestionHandler;

public class Question {
	
	private int id;
	private String title;
	private String type;
	private String users;
	private String question;
	private String difficulty;
	private String answer;
	private String marks;
	private String subject;
	private String used;
	
	
	public Question(int id, String title, String type, String targetUsers, String question, String difficulty,
			String answer, String marks, String subject, String used) {
		
		this.id = id;
		this.title = title;
		this.type = type;
		this.users = targetUsers;
		this.question = question;
		this.difficulty = difficulty;
		this.answer = answer;
		this.marks = marks;
		this.subject = subject;
		this.used = used;
	}


	public int getId() {
		return id;
	}


	public String getTitle() {
		return title;
	}


	public String getType() {
		return type;
	}


	public String getUsers() {
		return users;
	}


	public String getQuestion() {
		return question;
	}


	public String getDifficulty() {
		return difficulty;
	}


	public String getAnswer() {
		return answer;
	}

	public String getMarks() {
		return marks;
	}


	public String getSubject() {
		return subject;
	}


	public String getUsed() {
		return used;
	}

	

}
