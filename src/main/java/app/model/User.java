package app.model;

public class User {

    private String userId;
    private String username;
    private String address;
    private String mobno;
    private String password;
    private String role;

    public User() {}

    public User(String userId, String username, String address, String mobno, String password, String role) {
        this.userId = userId;
        this.username = username;
        this.address = address;
        this.mobno = mobno;
        this.password = password;
        this.role = role;
    }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getMobno() { return mobno; }
    public void setMobno(String mobno) { this.mobno = mobno; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}
