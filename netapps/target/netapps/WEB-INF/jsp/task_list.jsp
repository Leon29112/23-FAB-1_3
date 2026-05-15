<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Список задач</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        h1 { color: #333; }
        .variant-info { background: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px; }
        .variant-info p { margin: 5px 0; }
        .variant { font-weight: bold; color: #0066cc; }
        .task-card {
            border: 1px solid #ddd;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 15px;
            background: #f9f9f9;
        }
        .task-title {
            font-size: 16px;
            font-weight: bold;
            color: #0066cc;
        }
        .task-description {
            margin-top: 8px;
            color: #555;
            font-size: 14px;
            line-height: 1.4;
        }
        .empty-state {
            text-align: center;
            padding: 40px;
            background: #f0f0f0;
            border-radius: 5px;
            color: #666;
        }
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
        .nav-links { margin-top: 20px; }
        .nav-links a { margin-right: 15px; color: #0066cc; }
        .no-desc { color: #999; font-style: italic; font-size: 12px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Список задач</h1>
        
        <div class="variant-info">
            <p><strong>Вариант:</strong> <span class="variant"><c:out value="${sessionScope.code}"/></span></p>
        </div>
        
        <!-- Проверяем, есть ли задачи -->
        <c:choose>
            <c:when test="${empty tasks}">
                <div class="empty-state">
                    <p>😕 У вас пока нет задач</p>
                    <p>Создайте свою первую задачу!</p>
                </div>
            </c:when>
            
            <c:otherwise>
                <c:forEach items="${tasks}" var="task">
                    <div class="task-card">
                        <div class="task-title">📌 <c:out value="${task.title}"/></div>
                        <div class="task-description">
                            <c:choose>
                                <c:when test="${not empty task.description}">
                                    <c:out value="${task.description}"/>
                                </c:when>
                                <c:otherwise>
                                    <span class="no-desc">(нет описания)</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        
        <a href="${pageContext.request.contextPath}/app/tasks/create" class="btn">+ Создать задачу</a>
        
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/hello">← На главную</a>
        </div>
        
        <hr>
        <footer>
            Лабораторная работа 2: Формы и валидация
        </footer>
    </div>
</body>
</html>