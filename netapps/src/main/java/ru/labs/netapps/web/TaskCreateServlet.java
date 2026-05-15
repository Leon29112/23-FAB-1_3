package ru.labs.netapps.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

public class TaskCreateServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Проверка авторизации
        String username = (String) req.getSession().getAttribute("username");
        
        if (username == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        // Показываем форму
        req.getRequestDispatcher("/WEB-INF/jsp/task_form.jsp")
           .forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        
        // Проверка авторизации
        String username = (String) req.getSession().getAttribute("username");
        
        if (username == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        // Получаем данные из формы
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        
        // Проверка названия
        if (title == null || title.trim().length() < 3) {
            req.setAttribute("error", "Название должно быть не короче 3 символов");
            try {
                req.getRequestDispatcher("/WEB-INF/jsp/task_form.jsp")
                   .forward(req, resp);
            } catch (ServletException e) {
                e.printStackTrace();
            }
            resp.setStatus(400);
            return;
        }
        
        if (description == null) {
            description = "";
        }
        
        // Добавляем задачу ДЛЯ ЭТОГО ПОЛЬЗОВАТЕЛЯ
        TaskListServlet.addTask(username, title.trim(), description);
        
        // Перенаправляем на список
        resp.sendRedirect(req.getContextPath() + "/app/tasks");
    }
}