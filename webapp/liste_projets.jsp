<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Liste des Projets</title>
    <style>
        body { font-family: "Segoe UI", Tahoma, sans-serif; background-color: #f5f5f5; margin: 0; padding: 0; }
        h2 { text-align: center; margin-top: 30px; color: #333; }
        table {
            width: 90%; margin: 40px auto; border-collapse: collapse; background-color: #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1); border-radius: 10px; overflow: hidden;
        }
        th, td { padding: 12px 15px; border-bottom: 1px solid #ddd; text-align: center; }
        th { background-color: #007bff; color: white; }
        tr:hover { background-color: #f1f1f1; }
        input[type="submit"] {
            background-color: #dc3545; color: white; border: none;
            padding: 6px 10px; border-radius: 4px; cursor: pointer;
        }
        input[type="submit"]:hover { background-color: #b02a37; }
        a {
            display: block; text-align: center; margin: 20px; color: #007bff;
            text-decoration: none; font-weight: bold;
        }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<h2>Liste des Projets</h2>

<%
String message = "";
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://mysql_container:3306/gestion_projets?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC",
        "aziz",
        "aziz123"
    );

    if(request.getParameter("id") != null) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement ps = con.prepareStatement("DELETE FROM Projet WHERE id = ?");
        ps.setInt(1, id);
        int rows = ps.executeUpdate();
        if(rows > 0) {
            message = "Projet supprimé avec succès !";
        } else {
            message = "Aucun projet trouvé avec cet ID.";
        }
    }

    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM Projet ORDER BY id DESC");
%>

<p style="text-align:center; color:green;"><%= message %></p>
<table>
    <tr>
        <th>ID</th>
        <th>Nom du projet</th>
        <th>Description</th>
        <th>Date début</th>
        <th>Date fin</th>
        <th>Budget</th>
        <th>Responsable</th>
        <th>Action</th>
    </tr>
<%
    while(rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("nom_projet") %></td>
        <td><%= rs.getString("description") %></td>
        <td><%= rs.getDate("date_debut") %></td>
        <td><%= rs.getDate("date_fin") %></td>
        <td><%= rs.getDouble("budget") %></td>
        <td><%= rs.getString("responsable") %></td>
        <td>
            <form method="post" style="margin:0;">
                <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                <input type="submit" value="Supprimer">
            </form>
        </td>
    </tr>
<%
    }
    con.close();
} catch(Exception e) {
    out.println("<p style='color:red; text-align:center;'>Erreur : " + e.getMessage() + "</p>");
}
%>
</table>

<a href="ajouter_projet.jsp">➕ Ajouter un nouveau projet</a>
</body>
</html>
