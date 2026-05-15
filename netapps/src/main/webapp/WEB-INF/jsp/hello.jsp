<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pageTitle" value="Главная"/>

<!-- Подключаем шапку -->
<%@ include file="/WEB-INF/jsp/partials/header.jspf" %>

<h1>Лабораторная работа №1</h1>

<div style="background: #f0f0f0; padding: 20px; border-radius: 5px;">
    <p style="font-size: 18px;"><strong>Вариант:</strong> <c:out value="${sessionScope.code}"/></p>
    
    <ul style="list-style: none; padding: 0;">
        <li><strong>D (цифры):</strong> <c:out value="${sessionScope.digits}"/></li>
        <li><strong>LAST2:</strong> <c:out value="${sessionScope.last2}"/></li>
        <li><strong>LAST4:</strong> <c:out value="${sessionScope.last4}"/></li>
        <li><strong>SUM:</strong> <c:out value="${sessionScope.sum}"/></li>
        <li><strong>SEED:</strong> <c:out value="${sessionScope.seed}"/></li>
    </ul>
</div>

<br>
<a href="${pageContext.request.contextPath}/app/tasks" class="btn">Перейти к списку задач</a>

<!-- Подключаем подвал -->
<%@ include file="/WEB-INF/jsp/partials/footer.jspf" %>