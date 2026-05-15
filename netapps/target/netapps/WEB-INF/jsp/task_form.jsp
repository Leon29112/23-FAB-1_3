<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Создать задачу</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 600px; margin: 0 auto; }
        h1 { color: #333; }
        .info { background: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .info p { margin: 5px 0; }
        .variant { font-weight: bold; color: #0066cc; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: bold; margin-bottom: 5px; }
        input[type="text"], textarea { 
            width: 100%; 
            padding: 8px; 
            border: 1px solid #ccc; 
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea { height: 100px; font-family: Arial, sans-serif; }
        button { 
            background: #0066cc; 
            color: white; 
            padding: 10px 20px; 
            border: none; 
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover { background: #0052a3; }
        .error { 
            background: #ffcccc; 
            color: #cc0000; 
            padding: 10px; 
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .back-link { margin-top: 20px; display: block; }
        hr { margin: 20px 0; }
        footer { text-align: center; margin-top: 30px; color: #999; font-size: 12px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>➕ Создать новую задачу</h1>
        
        <div class="info">
            <p><strong>Вариант:</strong> <span class="variant"><c:out value="${sessionScope.code}"/></span></p>
            <p><strong>Требование:</strong> Название не короче 3 символов</p>
        </div>
        
        <!-- Показываем ошибку, если есть -->
        <c:if test="${not empty error}">
            <div class="error">
                <strong>Ошибка:</strong> <c:out value="${error}"/>
            </div>
        </c:if>
        
        <!-- Форма -->
        <form method="post" action="${pageContext.request.contextPath}/app/tasks/create">
            <div class="form-group">
                <label>Название задачи *</label>
                <input type="text" name="title" value="<c:out value='${lastTitle}'/>" placeholder="Введите название...">
            </div>
            
            <div class="form-group">
                <label>Описание (необязательно)</label>
                <textarea name="description" placeholder="Введите описание..."><c:out value='${lastDescription}'/></textarea>
            </div>
            
            <button type="submit">✨ Создать</button>
        </form>
        
        <a href="${pageContext.request.contextPath}/app/tasks" class="back-link">← Назад к списку</a>
        
        <hr>
        <footer>
            Лабораторная работа 2: Формы и валидация
        </footer>
    </div>
</body>
</html>