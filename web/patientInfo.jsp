<%@ page import="main.Business.Patient" %>
<%@ page import="main.Business.AppointmentList" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="main.Business.Appointment" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.time.format.DateTimeFormatterBuilder" %>
<%@ page import="java.util.Locale" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.util.Arrays" %>
<!--
Class: CIST 2373 Java Programming III
Term: Fall 2026
Instructor: Ronald Enz
Description: HTML page for final project
Author: Justin Notoma

By turning in this code, I Pledge:
    1. That I have completed the programming assignment independently
    2. I have not copied the code from a student or any source
    3. I have not given my code to any student
-->

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dentist Appointment - Your Info</title>
    <link rel="stylesheet" href="./styles/patientInfo.css">
</head>
<body>
    <header class="welcome-header">
        <jsp:useBean id="p1" class="main.Business.Patient" scope="session" />
        <h1>Welcome, <jsp:getProperty name="p1" property="firstName"/></h1>
        <a href="./index.html"> Logout <img src="./assets/icons/logoutIcon.svg" alt="Logout icon"> </a>
    </header>

    <main>
        <!-- Patient Appointment Information -->
            <%
                ArrayList<Appointment> appointmentList = p1.getAppointmentList();

                if (appointmentList.isEmpty()) {
                    out.println("<p>Temp</p>");
                } else {
//                    Get date
                    Appointment a1 = appointmentList.getFirst();
                    String apptDateTime = a1.getApptDateTime();

                    String time = apptDateTime.split(",")[2];
                    DateTimeFormatter formatter = new DateTimeFormatterBuilder()
                            .parseCaseInsensitive()
                            .appendPattern("MMM d, yyyy, ha")
                            .toFormatter(Locale.ENGLISH);
                    LocalDate date = LocalDate.parse(apptDateTime, formatter);

                    String month = String.valueOf(date.getMonth());
                    int day = date.getDayOfMonth();
                    int year = date.getYear();
                    String dayOfWeek = String.valueOf(date.getDayOfWeek());

//                    Set header
                    out.println("<header>");
                    out.println("<h2>Appointment Information</h2>");
                    out.println("<h3>" + month + "</h3>");
                    out.println("</header>");

//                    Get the day of the week
                    String[][] daysOfWeek = {{"SUNDAY", "Sun"}, {"MONDAY", "Mon"}, {"TUESDAY", "Tues"}, {"WEDNESDAY", "Wed"}, {"THURSDAY", "Thus"}, {"FRIDAY", "Fri"}, {"SATURDAY", "Sat"}};
                    int dayOfWeekIndex = 0;

                    for (int i = 0; i < daysOfWeek.length; i++) {
                        if (daysOfWeek[i][0].equals(dayOfWeek)) dayOfWeekIndex = i;
                    }

//                    Create Date container
                    out.println("<section>");
                    for (int i = 0; i < 7; i++) {
                        if (daysOfWeek[i][0].equals(dayOfWeek)) {
                            System.out.println("test");
                            out.println("<div class='date-container'>" +
                                            "<div class='date'>" +
                                                "<p>" + daysOfWeek[i][1] + "</p>" +
                                                "<p>" + day + "</p>" +
                                            "</div>" +
                                            "<div class='info'>" +
                                                "<p>" + a1.getProcName() + "</p>" +
                                                "<p>" + a1.getProDesc() + "</p>" +
                                                "<p>$" + a1.getCost() + "</p>" +
                                                "<p>" + time + "</p>" +
                                            "</div>" +
                                        "</div>"
                            );
                        } else {
                            int currentDay = date.minusDays(dayOfWeekIndex - i).getDayOfMonth();
                            date.minusDays(i).getDayOfWeek();
                            out.println("<div class='date-container'>" +
                                            "<div class='date'>" +
                                                "<p>" + daysOfWeek[i][1] + "</p>" +
                                                "<p>" + currentDay + "</p>" +
                                            "</div>" +
                                        "</div>"
                            );
                        }
                    }
                    out.println("</section>");

                }

            %>
    </main>

    <aside>
        <h2>Account Info</h2>
        <!-- Patient account Info -->
        <table>
            <thead>
                <tr>
                    <th>Label</th>
                    <th>Data</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>ID</td>
                    <td><jsp:getProperty name="p1" property="patID"/></td>
                </tr>

                <tr>
                    <td>Password</td>
                    <td><jsp:getProperty name="p1" property="password"/></td>
                </tr>
                <tr>
                    <td>First Name</td>
                    <td><jsp:getProperty name="p1" property="firstName"/></td>
                </tr>
                <tr>
                    <td>Last Name</td>
                    <td><jsp:getProperty name="p1" property="lastName"/></td>
                </tr>
                <tr>
                    <td>Address</td>
                    <td><jsp:getProperty name="p1" property="addr"/></td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td><jsp:getProperty name="p1" property="email"/></td>
                </tr>
                <tr>
                    <td>Insurance Company</td>
                    <td><jsp:getProperty name="p1" property="insCo"/></td>
                </tr>
            </tbody>
            
        </table>
    </aside>
</body>
</html>