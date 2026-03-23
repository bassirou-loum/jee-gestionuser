<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Modifier un Utilisateur</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
        background-color: #f4f4f4;
    }
    h1 {
        color: #333;
    }
    .form-container {
        max-width: 500px;
        background-color: white;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .form-group {
        margin-bottom: 15px;
    }
    label {
        display: block;
        margin-bottom: 5px;
        color: #333;
        font-weight: bold;
    }
    input[type="text"],
    input[type="email"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        box-sizing: border-box;
    }
    .btn {
        padding: 10px 20px;
        text-decoration: none;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        margin-right: 10px;
    }
    .btn-submit {
        background-color: #2196F3;
    }
    .btn-cancel {
        background-color: #757575;
    }
    .btn:hover {
        opacity: 0.8;
    }
</style>
</head>
<body>
    <h1>Modifier un Utilisateur</h1>

    <div class="form-container">
        <form method="post" action="<c:url value='/updateUser'/>">
            <input type="hidden" name="id" value="${utilisateur.id}">

            <div class="form-group">
                <label for="nom">Nom:</label>
                <input type="text" id="nom" name="nom" value="${utilisateur.nom}" required>
            </div>

            <div class="form-group">
                <label for="prenom">Prénom:</label>
                <input type="text" id="prenom" name="prenom" value="${utilisateur.prenom}" required>
            </div>

            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="${utilisateur.email}" required>
            </div>

            <button type="submit" class="btn btn-submit">Modifier</button>
            <a href="<c:url value='/list'/>" class="btn btn-cancel">Annuler</a>
        </form>
    </div>
</body>
</html>
