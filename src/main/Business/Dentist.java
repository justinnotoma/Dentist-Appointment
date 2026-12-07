package main.Business;

import io.github.cdimascio.dotenv.Dotenv;

import java.sql.*;
import java.util.ArrayList;

public class Dentist {
    String id;
    String password;
    String firstName;
    String lastName;
    String email;
    int office;
    public AppointmentList appointmentList = new AppointmentList();

    public Dentist() {
        id = "";
        password = "";
        firstName = "";
        lastName = "";
        email = "";
        office = -1;
    }

    public Dentist(String id, String password, String firstName, String lastName, String email, int office) {
        this.id = id;
        this.password = password;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.office = office;
    }

//    Database methods
    private Connection createConnection() {
        try {
            Class.forName("net.ucanaccess.jdbc.UcanaccessDriver");
            Dotenv dotenv = Dotenv.configure().directory(".env").load();
            String connURL = dotenv.get("DATABASE_URL");

            return DriverManager.getConnection(connURL);
        } catch (ClassNotFoundException e) {
            System.out.println("Class not found");
            throw new RuntimeException(e);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void selectDB(String email) {
        try {
            Connection conn = createConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Dentists WHERE email=?");
            stmt.setString(1, email);
            ResultSet data = stmt.executeQuery();

            if (data.next()) {
                setId(data.getString("id"));
                setPassword(data.getString("passwd"));
                setFirstName(data.getString("firstName"));
                setLastName(data.getString("lastName"));
                setEmail(data.getString("email"));
                setOffice(data.getInt("office"));
            }

            selectAppointments(id);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void selectDBByID(String id) {
        try {
            Connection conn = createConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Dentists WHERE id=?");
            stmt.setString(1, id);
            ResultSet data = stmt.executeQuery();

            if (data.next()) {
                setId(data.getString("id"));
                setPassword(data.getString("passwd"));
                setFirstName(data.getString("firstName"));
                setLastName(data.getString("lastName"));
                setEmail(data.getString("email"));
                setOffice(data.getInt("office"));
            }

            selectAppointments(id);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void selectAppointments(String denID) {
        try {
            Connection conn = createConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Appointments a1, Procedures p1 WHERE p1.procCode = a1.procCode AND a1.dentId=?");
            stmt.setString(1, denID);
            ResultSet data = stmt.executeQuery();

            while (data.next()) {
                String apptDateTime = data.getString("apptDateTime");
                String patId = data.getString("patId");
                String procCode = data.getString("procCode");
                String procName = data.getString("procName");
                String procDesc = data.getString("procDesc");
                float cost = data.getFloat("cost");

                Appointment a1 = new Appointment(apptDateTime, patId, denID, procCode, procName, procDesc, cost);
                appointmentList.addAppointment(a1);
            }

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void updateInfo(String dentID, String password, String firstName, String lastName, String email, int office) {
        try {
            Connection conn = createConnection();
            PreparedStatement stmt = conn.prepareStatement("UPDATE Dentists SET passwd=?, firstName=?, lastName=?, email=?, office=? WHERE id=?");
            stmt.setString(1, password);
            stmt.setString(2, firstName);
            stmt.setString(3, lastName);
            stmt.setString(4, email);
            stmt.setInt(5, office);
            stmt.setString(6, dentID);

            int data = stmt.executeUpdate();
            System.out.println(data);

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

//    Set and Get methods
    public String getId() { return id; }
    public String getPassword() { return password; }
    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
    public String getEmail() { return email; }
    public int getOffice() { return office; }
    public ArrayList<Appointment> getAppointmentList() { return appointmentList.getList(); }

    public void setId(String id) { this.id = id; }
    public void setPassword(String password) { this.password = password; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    public void setEmail(String email) { this.email = email; }
    public void setOffice(int office) { this.office = office; }
}
