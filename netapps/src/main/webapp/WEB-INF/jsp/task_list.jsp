<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Список задач"/>

<!-- Подключаем шапку -->
<%@ include file="/WEB-INF/jsp/partials/header.jspf" %>

<h1>Список задач</h1>

<!-- Информация о пользователе -->
<div class="user-info">
    <span>👤 <strong>Пользователь:</strong> <c:out value="${username}"/></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger" style="background: #cc0000;">Выйти</a>
</div>

<!-- Информация о сортировке -->
<div style="background: #f0f0f0; padding: 10px; border-radius: 5px; margin-bottom: 20px; font-size: 14px;">
  	<strong>Сортировка:</strong> <c:out value="${sortRule}"/>
</div>

<!-- Проверяем, есть ли задачи -->
<c:choose>
    <c:when test="${empty tasks}">
        <div class="empty-state">
            <p>У вас пока нет задач</p>
            <p>Создайте свою первую задачу!</p>
        </div>
    </c:when>
    
    <c:otherwise>
        <!-- Перебираем все задачи и показываем -->
        <c:forEach items="${tasks}" var="task">
            <div class="task-card">
                <div class="task-title">📌 <c:out value="${task.title}"/></div>
                
                <c:if test="${not empty task.description}">
                    <div class="task-description">
                        Описание: <c:out value="${task.description}"/>
                    </div>
                </c:if>
                
                <div class="task-date">
                    Создана: <c:out value="${task.formattedDate}"/>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>

<a href="${pageContext.request.contextPath}/app/tasks/create" class="btn">+ Создать задачу</a>

<!-- Подключаем подвал -->
<%@ include file="/WEB-INF/jsp/partials/footer.jspf" %>