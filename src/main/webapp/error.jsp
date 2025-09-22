<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulario</title>

    <style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #e0f7ec, #e6f0fa); 
        margin: 0;
        padding: 0;
        color: #333;
    }

    h1 {
        text-align: center;
        margin-top: 40px;
        color: #2c6e91; 
    }

    form {
        background-color: #ffffff;
        max-width: 420px;
        margin: 40px auto;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
        border-top: 6px solid #ff9800; 
    }

    .error-bg {
        background-color: #ffe0b2; 
        border-left: 5px solid #ff9800;
        padding: 10px;
        border-radius: 8px;
        margin-bottom: 15px;
    }

    label {
        display: block;
        margin-bottom: 8px;
        font-weight: bold;
        color: #2c6e91; 
    }

    input[type="text"],
    input[type="password"] {
        width: 95%; 
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #b3d7c4; 
        border-radius: 8px;
        font-size: 15px;
        transition: 0.3s;
        display: block;
        margin-left: auto;
        margin-right: auto;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
        outline: none;
        border-color: #2c6e91; 
        box-shadow: 0 0 6px rgba(44, 110, 145, 0.3);
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 8px;
        background: linear-gradient(135deg, #4CAF50, #66bb6a); 
        color: white;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: linear-gradient(135deg, #43a047, #388e3c);
        transform: scale(1.02);
    }

    .error {
        color: #ff5722; 
        text-align: center;
        margin-top: 15px;
        font-weight: bold;
    }
</style>

</head>
<body>
    <h1>Formulario de Registro</h1>
    <form action="procesarFormulario" method="post" autocomplete="off" novalidate
        class="<%= request.getAttribute("errorExists") != null ? "error-bg" : "" %>">
        <label for="usuario">Usuario:</label>
        <input type="text" id="usuario" name="usuario">
        
        <label for="clave">Clave:</label>
        <input type="password" id="clave" name="clave">
        
        <input type="submit" value="Enviar">
    </form>
    <%
        String error = (String) request.getAttribute("error");
        if (error != null) {
    %>
    <p class="error"><%= error %></p>
    <%
        }
    %>
</body>
</html>
