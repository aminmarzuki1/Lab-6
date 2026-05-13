/*
 * Name: ABDUL MUHAIMIN BIN MARZUKI
 * Student ID: S77048
 * Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
 * Date: 13/5/2026
 */

package lab6.com;

public class Student {

    private String stuid;
    private String stuname;
    private String stuprogram;
    private String address;

    public Student() {
    }

    public String getStuid() {
        return stuid;
    }

    public void setStuid(String stuid) {

        // Regular Expression
        // Must start with capital letters followed by numbers
        if(stuid.matches("[A-Z]{2}[0-9]+")) {
            this.stuid = stuid;
        }
        else {
            throw new IllegalArgumentException(
                "Student ID must start with capital letters followed by numbers. Example: UK12345"
            );
        }
    }

    public String getStuname() {
        return stuname;
    }

    public void setStuname(String stuname) {
        this.stuname = stuname;
    }

    public String getStuprogram() {
        return stuprogram;
    }

    public void setStuprogram(String stuprogram) {
        this.stuprogram = stuprogram;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
}