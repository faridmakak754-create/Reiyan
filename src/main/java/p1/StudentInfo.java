package p1;

public class StudentInfo {
    private String student_id;
    private String name;
    private String father;
    private String mother;
    private String course;
    private String dob;
    private String gender;
    private String address;
    private String phone;
    private String email;
    private String image_path;
    private String status;
    
    // Default constructor
    public StudentInfo() {
    }
    
    // Getters and setters
    public String getStudent_id() {
        return student_id;
    }
    
    public void setStudent_id(String student_id) {
        this.student_id = student_id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getFather() {
        return father;
    }
    
    public void setFather(String father) {
        this.father = father;
    }
    
    public String getMother() {
        return mother;
    }
    
    public void setMother(String mother) {
        this.mother = mother;
    }
    
    public String getCourse() {
        return course;
    }
    
    public void setCourse(String course) {
        this.course = course;
    }
    
    public String getDob() {
        return dob;
    }
    
    public void setDob(String dob) {
        this.dob = dob;
    }
    
    public String getGender() {
        return gender;
    }
    
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public String getAddress() {
        return address;
    }
    
    public void setAddress(String address) {
        this.address = address;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getImagePath() {
        return image_path;
    }
    
    public void setImagePath(String imagePath) {
        this.image_path = imagePath;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    @Override
    public String toString() {
        return "StudentInfo [student_id=" + student_id + ", name=" + name + ", father=" + father + 
               ", mother=" + mother + ", course=" + course + ", dob=" + dob + ", gender=" + gender + 
               ", address=" + address + ", phone=" + phone + ", email=" + email + 
               ", imagePath=" + image_path + ", status=" + status + "]";
    }
}