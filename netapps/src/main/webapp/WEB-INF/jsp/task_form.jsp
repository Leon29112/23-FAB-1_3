<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Создать задачу"/>

<!-- Подключаем шапку -->
<%@ include file="/WEB-INF/jsp/partials/header.jspf" %>

<h1>➕ Создать новую задачу</h1>

<div style="background: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
    <p><strong>Вариант:</strong> <c:out value="${sessionScope.code}"/></p>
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
        <input type="text" name="title" placeholder="Введите название...">
    </div>
    
    <div class="form-group">
        <label>Описание</label>
        <textarea name="description" placeholder="Введите описание (необязательно)..."></textarea>
    </div>
    
    <button type="submit" class="btn">✨ Создать</button>
</form>

<br>
<a href="${pageContext.request.contextPath}/app/tasks" style="color: #0066cc;">← Назад к списку</a>

<!-- Подключаем подвал -->
<%@ include file="/WEB-INF/jsp/partials/footer.jspf" %>