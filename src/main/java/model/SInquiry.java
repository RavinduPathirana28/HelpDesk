package model;

public class SInquiry {
	private int IID;
	private String email;
	private String subject;
	private String message;
	
	public SInquiry() {
	}

	public int getIID() {
		return IID;
	}

	public void setIID(int iID) {
		IID = iID;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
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
