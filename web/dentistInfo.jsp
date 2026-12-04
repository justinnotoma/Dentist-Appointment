<%@ page import="main.Business.Appointment" %>
<%@ page import="main.Business.AppointmentList" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.time.format.DateTimeFormatterBuilder" %>
<%@ page import="java.util.Locale" %>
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
    <link rel="stylesheet" href="./styles/dentistInfo.css">
</head>
<body>
    <header class="welcome-header">
        <jsp:useBean id="d1" class="main.Business.Dentist" scope="session" />
        <h1>Welcome, <jsp:getProperty name="d1" property="firstName"/></h1>
        <a href="./index.html"> Logout <img src="./assets/icons/logoutIcon.svg" alt="Logout icon"> </a>
    </header>

    <aside>
        <h2>Account Info</h2>
        <!-- Patient account Info -->
        <table>
            <thead>
                <tr>
                    <th>Label</th>
                    <th>ID</th>
                    <th>Password</th>
                    <th>First name</th>
                    <th>Last name</th>
                    <th>Email</th>
                    <th>Office</th>
                </tr>
            </thead>

            <tbody>
                <tr>
                    <td>Data</td>
                    <td><jsp:getProperty name="d1" property="id"/></td>
                    <td><jsp:getProperty name="d1" property="password"/></td>
                    <td><jsp:getProperty name="d1" property="firstName"/></td>
                    <td><jsp:getProperty name="d1" property="lastName"/></td>
                    <td><jsp:getProperty name="d1" property="email"/></td>
                    <td><jsp:getProperty name="d1" property="office"/></td>
                </tr>
            </tbody>
            
        </table>
    </aside>

    <main>
        <!-- Dentist Appointment Information -->
        <header>
            <h2>Appointment Information</h2>
            <%
                ArrayList<Appointment> appointmentList = d1.getAppointmentList();
                LocalDate today;
                System.out.println(appointmentList);

                if (appointmentList.isEmpty()) today = LocalDate.now();
                else {
                    DateTimeFormatter formatter = new DateTimeFormatterBuilder()
                            .parseCaseInsensitive()
                            .appendPattern("MMM d, yyyy, ha")
                            .toFormatter(Locale.ENGLISH);
                    today = LocalDate.parse(appointmentList.getFirst().getApptDateTime(), formatter);
                }
                System.out.println(today);

                out.println("<h3>" + today.getMonth() + "</h3>");
            %>
        </header>

        <!-- Date containers -->
        <section>
            <div class="date-container">
                <%
                    ArrayList<Integer> dates = new ArrayList<>();
                    String[][] daysOfWeek = {{"SUNDAY", "Sun"}, {"MONDAY", "Mon"}, {"TUESDAY", "Tues"}, {"WEDNESDAY", "Wed"}, {"THURSDAY", "Thurs"}, {"FRIDAY", "Fri"}, {"SATURDAY", "Sat"}};
                    boolean hasPass = false;

                    for (int i = 0; i < 7; i++) {
                        hasPass = String.valueOf(today.getDayOfWeek()).equals(daysOfWeek[i][0]);
                        if (hasPass) {
                            out.println(
                                    "<div class='date'>" +
                                        "<h4>" + daysOfWeek[i][1] + "</h4>" +
                                        "<p>" + today.getDayOfMonth() + "</p>" +
                                    "</div>"
                            );
                            dates.add(today.getDayOfMonth());
                        } else {
                            int amountToSubtract = (today.getDayOfWeek().getValue()) - i;
                            out.println(
                                    "<div class='date'>" +
                                            "<h4>" + daysOfWeek[i][1] + "</h4>" +
                                            "<p>" + today.minusDays(amountToSubtract).getDayOfMonth() + "</p>" +
                                            "</div>"
                            );
                            dates.add(today.minusDays(amountToSubtract).getDayOfMonth());
                        }
                    }

                %>
            </div>

            <aside class="time-labels-container">
                <p>12am</p>
                <p>1am</p>
                <p>2am</p>
                <p>3am</p>
                <p>4am</p>
                <p>5am</p>
                <p>6am</p>
                <p>7am</p>
                <p>8am</p>
                <p>9am</p>
                <p>10am</p>
                <p>11am</p>
                <p>12pm</p>
                <p>1pm</p>
                <p>2pm</p>
                <p>3pm</p>
                <p>4pm</p>
                <p>5pm</p>
                <p>6pm</p>
                <p>7pm</p>
                <p>8pm</p>
                <p>9pm</p>
                <p>10pm</p>
                <p>11pm</p>
            </aside>

            <div class="time-container">
<%--                <div class="appointment" style="grid-column: 2 / 2; grid-row: 11 / 13;">--%>
<%--                    <p class="name">Cleaning/Exam</p>--%>
<%--                    <p>10am</p>--%>
<%--                </div>--%>

                <%
                    for (int i = 0; i < appointmentList.size(); i++) {
                        DateTimeFormatter formatter = new DateTimeFormatterBuilder()
                                .parseCaseInsensitive()
                                .appendPattern("MMM d, yyyy, ha")
                                .toFormatter(Locale.ENGLISH);
                        LocalDate date = LocalDate.parse(appointmentList.get(i).getApptDateTime(), formatter);
                        String time = appointmentList.get(i).getApptDateTime().split(",")[2];
                        String procName= appointmentList.get(i).getProcName();
//
                        if (dates.contains(date.getDayOfMonth())) {
                            int weekPosition = dates.indexOf(date.getDayOfMonth()) + 1;

                            int hour = Integer.parseInt(time.substring(1, time.length() - 2));
                            if (time.contains("pm")) hour += 12;
                            System.out.println(hour);

                            int timeStartPosition = hour + 1;
                            int timeEndPosition = hour + 2;

                            out.println(
                                    "<div class='appointment' style=" +
                                    "grid-column:" + weekPosition + "/" + weekPosition + ";" +
                                    "grid-row:" + timeStartPosition + "/" + timeEndPosition + ";" +
                                            "<p class='name'>" + appointmentList.get(i).getProcName() + "</p>" +
                                            "<p class='time'>" + time + "</p>" +
                                    "</div>"
                            );
                        }
                    }
                %>
            </div>

            <div class="grid-patten">
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
                <div></div>
            </div>
        </section>
    </main>

    
</body>
</html>