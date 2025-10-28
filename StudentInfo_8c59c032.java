public class Student {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 业务方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.0) {
            return "Average";
        } else {
            return "Needs Improvement";
        }
    }

    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }

    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    public static void main(String[] args) {
        // 创建学生对象示例
        Student student1 = new Student("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        Student student2 = new Student("Bob Smith", 19, "S002", "Mathematics", 3.2);

        // 显示学生信息
        System.out.println(student1);
        System.out.println("Status: " + student1.getStudentStatus());
        System.out.println("Is excellent student: " + student1.isExcellentStudent());

        System.out.println();

        System.out.println(student2);
        System.out.println("Status: " + student2.getStudentStatus());
        System.out.println("Is excellent student: " + student2.isExcellentStudent());

        // 测试业务方法
        student1.study("Java Programming");
        student1.takeExam("Data Structures");
    }
}