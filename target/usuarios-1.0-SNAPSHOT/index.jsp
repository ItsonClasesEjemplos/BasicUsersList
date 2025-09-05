<%-- 
    Document   : index
    Created on : Sep 3, 2025, 1:06:49 PM
    Author     : brian
--%>

<%@page import="java.util.List"%>
<%@page import="Modelos.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <%
            String mensaje = "Este es un mensaje desde JAVA";
            %>
         <%=mensaje %>
         <h1>Agrega un usuario</h1>
         <form action="SvUsuarios" method="POST">
             <p>
                 Nombre: <input type="text" name="name">
             </p>
             <p>
                 Apellido: <input type="text" name="lastname">
             </p>
             <button type="submit">Enviar</button>
         </form>
         
         <p>**************************************************************************</p>
         <form action="SvUsuarios" method="GET">
             <button type="submit">Cargar</button>
         </form>
         
         <%
            List<User> users = (List<User>) request.getSession().getAttribute("listaUsers");
            if (users != null && !users.isEmpty()) {
        %>
            <h1>Lista de usuarios</h1> 
            <%
                int index = 1;
                for (User user : users) {
            %>
                <p>Usuario No.<%= index %></p>
                <p>Nombre: <%= user.getName() %></p>
                <p>Apellido: <%= user.getLastname() %></p>
                <br/>
            <%
                    index++;
                }
            %>
        <%
            } else {
        %>
            <p>No hay usuarios registrados.</p>
        <%
            }
        %>

         
    </body>
</html>
