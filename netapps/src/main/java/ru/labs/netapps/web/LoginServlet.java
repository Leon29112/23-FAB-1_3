package ru.labs.netapps.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class LoginServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Просто показываем форму входа
        req.getRequestDispatcher("/WEB-INF/jsp/login.jsp")
           .forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException, ServletException {
        
        // Получаем имя пользователя из формы
        String username = req.getParameter("username");
        
        // Проверяем, что имя не пустое
        if (username == null || username.trim().isEmpty()) {
            req.setAttribute("error", "Введите имя пользователя");
            req.getRequestDispatcher("/WEB-INF/jsp/login.jsp")
               .forward(req, resp);
            return;
        }
        
        username = username.trim();
        
        // ПРОВЕРКА ПО ВАРИАНТУ
        // Правило: содержит "15" ИЛИ длина >= 6
        boolean hasLast2 = username.contains("15");
        boolean isLongEnough = username.length() >= 6;
        
        if (!hasLast2 && !isLongEnough) {
            req.setAttribute("error", 
                "Имя должно содержать '15' или быть не короче 6 символов");
            req.getRequestDispatcher("/WEB-INF/jsp/login.jsp")
               .forward(req, resp);
            return;
        }
        
        // ВСЁ ХОРОШО - сохраняем имя в сессию
        req.getSession(true).setAttribute("username", username);
        
        // Перенаправляем на список задач
        resp.sendRedirect(req.getContextPath() + "/app/tasks");
    }
}