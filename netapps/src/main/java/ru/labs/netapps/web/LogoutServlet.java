package ru.labs.netapps.web;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class LogoutServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        
        // Получаем сессию (не создаём новую, если её нет)
        HttpSession session = req.getSession(false);
        
        if (session != null) {
            // Удаляем сессию (выход)
            session.invalidate();
        }
        
        // Перенаправляем на главную страницу
        resp.sendRedirect(req.getContextPath() + "/hello?code=22%D0%A4%D0%90%D0%91%D0%98%D0%92115");
    }
}