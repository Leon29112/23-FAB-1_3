package ru.labs.netapps.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.Duration;
import java.time.Instant;
import java.util.UUID;

/**
 * Фильтр для логирования всех запросов
 */
public class RequestLoggingFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                         FilterChain chain) 
            throws IOException, ServletException {
        
        // Превращаем в HTTP-запрос/ответ (чтобы работать с HTTP-методами)
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // Получаем LAST4 из сессии
        String last4 = (String) httpRequest.getSession().getAttribute("last4");
        if (last4 == null || last4.isBlank()) {
            last4 = "0000";
        }
        
        // Генерируем уникальный ID запроса
        String requestId = last4 + "-" + UUID.randomUUID().toString();
        
        // Сохраняем ID в атрибуты запроса (для использования в JSP)
        request.setAttribute("requestId", requestId);
        
        // Добавляем заголовки в ответ
        httpResponse.setHeader("X-Request-Id", requestId);
        httpResponse.setHeader("X-Variant", last4);
        
        // Запоминаем время начала обработки
        Instant start = Instant.now();
        
        // Обрабатываем запрос (выполняем сервлет)
        chain.doFilter(request, response);
        
        // Вычисляем сколько времени заняла обработка
        long duration = Duration.between(start, Instant.now()).toMillis();
        
        // ПИШЕМ ЛОГ в консоль Tomcat
        System.out.println("[" + requestId + "] " + 
                          httpRequest.getMethod() + " " + 
                          httpRequest.getRequestURI() + " " +
                          httpResponse.getStatus() + " - " + 
                          duration + "ms");
    }
}