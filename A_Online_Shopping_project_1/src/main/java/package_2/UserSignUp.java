package package_2;

public class UserSignUp {
 private String name;
 private String email;
 private String mobile_number;
 private String security_question ;
 private String answer;
 private String password;
 
public UserSignUp() {
	super();
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}

public String getEmail() {
	return email;
}
public void setEmail(String email) {
	this.email = email;
}
public String getMobile_number() {
	return mobile_number;
}
public void setMobile_number(String mobile_number) {
	this.mobile_number = mobile_number;
}
public String getSecurity_question() {
	return security_question;
}
public void setSecurity_question(String security_question) {
	this.security_question = security_question;
}
public String getAnswer() {
	return answer;
}
public void setAnswer(String answer) {
	this.answer = answer;
}
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}

@Override
public String toString() {
	return "UserSignUp [name=" + name + ", email=" + email + ", mobile_number=" + mobile_number + ", security_question="
			+ security_question + ", answer=" + answer + ", password=" + password + "]";
} 
}
