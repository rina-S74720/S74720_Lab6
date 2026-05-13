package lab6.com;

public class Book {

    private String stuno;
    private String name;
    private String program;
    private String address;

    // Getter for stuno
    public String getStuno() {
        return stuno;
    }

    // Setter for stuno
    public void setStuno(String stuno) {

        // Example: AB123
        if(stuno.matches("[A-Z]{2}[0-9]{5}")) {

            this.stuno = stuno;

        }

        else {

            this.stuno = "INVALID";

        }

    }

    // Getter for name
    public String getName() {
        return name;
    }

    // Setter for name
    public void setName(String name) {
        this.name = name;
    }

    // Getter for program
    public String getProgram() {
        return program;
    }

    // Setter for program
    public void setProgram(String program) {
        this.program = program;
    }

    // Getter for address
    public String getAddress() {
        return address;
    }

    // Setter for address
    public void setAddress(String address) {
        this.address = address;
    }

}