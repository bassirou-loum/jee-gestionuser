<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste des Utilisateurs</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
        background-color: #f4f4f4;
    }
    h1 {
        color: #333;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        background-color: white;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    th, td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #4CAF50;
        color: white;
    }
    tr:hover {
        background-color: #f5f5f5;
    }
    .btn {
        padding: 6px 12px;
        text-decoration: none;
        color: white;
        border-radius: 4px;
        margin-right: 5px;
        display: inline-block;
    }
    .btn-add {
        background-color: #4CAF50;
        margin-bottom: 20px;
    }
    .btn-edit {
        background-color: #2196F3;
    }
    .btn-delete {
        background-color: #f44336;
    }
    .btn:hover {
        opacity: 0.8;
    }
</style>
</head>
<body>
    <h1>Gestion des Utilisateurs</h1>

    <a href="<c:url value='/addUser'/>" class="btn btn-add">Ajouter un utilisateur</a>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="utilisateur" items="${utilisateurs}">
                <tr>
                    <td>${utilisateur.id}</td>
                    <td>${utilisateur.nom}</td>
                    <td>${utilisateur.prenom}</td>
                    <td>${utilisateur.email}</td>
                    <td>
                        <a href="<c:url value='/updateUser?id=${utilisateur.id}'/>" class="btn btn-edit">Modifier</a>
                        <a href="<c:url value='/deleteUser?id=${utilisateur.id}'/>" class="btn btn-delete"
                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?');">Supprimer</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>