<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Вход в систему"/>

<!-- Подключаем шапку -->
<%@ include file="/WEB-INF/jsp/partials/header.jspf" %>

<h1>Вход в систему</h1>

<div style="background: #f0f0f0; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
    <p><strong>Вариант:</strong> <c:out value="${sessionScope.code}"/></p>
    <p><strong>Правило входа:</strong> Имя должно содержать "15" <strong>ИЛИ</strong> быть длиннее 6 символов</p>
    <p><strong>Примеры:</strong> user15, longname123, ivan15</p>
</div>

<!-- Показываем ошибку, если есть -->
<c:if test="${not empty error}">
    <div class="error">
        <strong>Ошибка:</strong> <c:out value="${error}"/>
    </div>
</c:if>

<!-- Форма входа -->
<form method="post" action="${pageContext.request.contextPath}/login">
    <div class="form-group">
        <label>Имя пользователя</label>
        <input type="text" name="username" placeholder="Введите ваше имя...">
    </div>
    
    <button type="submit" class="btn">Войти</button>
</form>

<br>
<a href="${pageContext.request.contextPath}/hello" style="color: #0066cc;">На главную</a>

<!-- Подключаем подвал -->
<%@ include file="/WEB-INF/jsp/partials/footer.jspf" %>