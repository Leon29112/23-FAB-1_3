<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hello - Лабораторная работа 1</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 600px; margin: 0 auto; }
        .info { background: #f0f0f0; padding: 20px; border-radius: 5px; }
        h1 { color: #333; }
        .variant { font-weight: bold; color: #0066cc; font-size: 18px; }
        ul { list-style: none; padding: 0; }
        li { padding: 5px 0; }
        .btn {
            display: inline-block;
            background: #0066cc;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            margin-top: 10px;
        }
        .btn:hover { background: #0052a3; }
        hr { margin: 20px 0; }
        footer { text-align: center; margin-top: 30px; color: #999; font-size: 12px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Лабораторная работа №1</h1>
        
        <div class="info">
            <p class="variant">Вариант: <c:out value="${sessionScope.code}"/></p>
            
            <ul>
                <li><strong>D (цифры):</strong> <c:out value="${sessionScope.digits}"/></li>
                <li><strong>LAST2:</strong> <c:out value="${sessionScope.last2}"/></li>
                <li><strong>LAST4:</strong> <c:out value="${sessionScope.last4}"/></li>
                <li><strong>SUM:</strong> <c:out value="${sessionScope.sum}"/></li>
                <li><strong>SEED:</strong> <c:out value="${sessionScope.seed}"/></li>
            </ul>
        </div>
        
        <a href="${pageContext.request.contextPath}/app/tasks" class="btn">Перейти к списку задач →</a>
        
        <hr>
        <footer>
            Лабораторная работа 1: Старт Maven WAR + Tomcat 10.1
        </footer>
    </div>
</body>
</html>