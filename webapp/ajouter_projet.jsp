<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Ajouter un Projet</title>
    <meta charset="UTF-8">
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
        }
        h2 {
            text-align: center;
            color: #333;
            margin-top: 30px;
        }
        form {
            background-color: #fff;
            width: 50%;
            margin: 40px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        label {
            display: block;
            font-weight: bold;
            margin-top: 15px;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }
        textarea { resize: vertical; height: 100px; }
        input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            margin-top: 20px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"]:hover { background-color: #0056b3; }
        a { display: block; text-align: center; margin-top: 20px; color: #007bff; text-decoration: none; }
        a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<h2>Ajouter un Projet</h2>

<form method="post">
    <label>Nom du projet :</label>
    <input type="text" name="nom_projet" required>

    <label>Description :</label>
    <textarea name="description" required></textarea>

    <label>Date de début :</label>
    <input type="date" name="date_debut" required>

    <label>Date de fin :</label>
    <input type="date" name="date_fin" required>

    <label>Budget :</label>
    <input type="number" name="budget" step="0.01" required>

    <label>Responsable :</label>
    <input type="text" name="responsable" required>

    <input type="submit" value="Ajouter le projet">
</form>

<%
if(request.getParameter("nom_projet") != null) {
    String nom_projet = request.getParameter("nom_projet");
    String description = request.getParameter("description");
    String date_debut = request.getParameter("date_debut");
    String date_fin = request.getParameter("date_fin");
    double budget = Double.parseDouble(request.getParameter("budget"));
    String responsable = request.getParameter("responsable");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://mysql_container:3306/gestion_projets?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC",
            "aziz",
            "aziz123"
        );

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO Projet (nom_projet, description, date_debut, date_fin, budget, responsable) VALUES (?, ?, ?, ?, ?, ?)"
        );
        ps.setString(1, nom_projet);
        ps.setString(2, description);
        ps.setString(3, date_debut);
        ps.setString(4, date_fin);
        ps.setDouble(5, budget);
        ps.setString(6, responsable);
        ps.executeUpdate();
        con.close();
        out.println("<p style='color:green; text-align:center;'>Projet ajouté avec succès !</p>");
    } catch (Exception e) {
        out.println("<p style='color:red; text-align:center;'>Erreur : " + e.getMessage() + "</p>");
    }
}
%>

<a href="liste_projets.jsp">Voir la liste des projets</a>
</body>
</html>
