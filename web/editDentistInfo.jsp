<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="./styles/editDentistInfo.css">
</head>
<body>
    <form action="UpdateDentistInfoServlet">
        <header>
            <jsp:useBean id="d1" class="main.Business.Dentist" scope="session" />
            <h1>Welcome, <jsp:getProperty name="d1" property="firstName"/></h1>

            <section>
                <a href="./index.html">Logout <img src="./assets/icons/logoutIcon.svg" alt="Logout icon"></a>
                <button type="submit" class="save">Save <img src="./assets/icons/saveIcon.svg" alt="Save icon" /> </button>
            </section>
        </header>

        <main>
            <div class="row" id="row-header">
                <h2>Your Information</h2>
            </div>

            <div class="row" id="row-1">
                <label for="edit-id"><p>ID</p></label>
                <%
                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='id' " +
                                "required " +
                                "id='edit-id' " +
                                "maxlength='4' " +
                                "value='" + d1.getId() + "'" +
                                "readonly" +
                            ">"
                    );

                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='password' " +
                                "required " +
                                "id='edit-password' " +
                                "maxlength='5' " +
                                "value='" + d1.getPassword() + "'" +
                            ">"
                    );
                %>
                <label for="edit-password"><p>Password</p></label>
            </div>

            <div class="row" id="row-2">
                <label for="edit-id"><p>First Name</p></label>
                <%
                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='first-name' " +
                                "required " +
                                "id='edit-first-name' " +
                                "maxlength='30' " +
                                "value='" + d1.getFirstName() + "'" +
                            ">"
                    );

                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='last-name' " +
                                "required " +
                                "id='edit-last-name' " +
                                "maxlength='30' " +
                                "value='" + d1.getLastName() + "'" +
                            ">"
                    );
                %>
                <label for="edit-id"><p>Last Name</p></label>

            </div>

            <div class="row" id="row-3">
                <label for="edit-id"><p>Email</p></label>
                <%
                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='email' " +
                                "required " +
                                "id='edit-email' " +
                                "maxlength='30' " +
                                "value='" + d1.getEmail() + "'" +
                            ">"
                    );

                    out.println(
                            "<input " +
                                "type='text' " +
                                "name='office' " +
                                "required " +
                                "id='edit-office' " +
                                "maxlength='3' " +
                                "value='" + d1.getOffice() + "'" +
                                "pattern='^[0-9]*$'" +
                            ">"
                    );
                %>
                <label for="edit-id"><p>Office</p></label>
            </div>
        </main>
    </form>
</body>
</html>