package ru.labs.netapps.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ru.labs.netapps.model.Variant;
import ru.labs.netapps.util.VariantUtil;

import java.io.IOException;
// Обработка запросов
public class HelloServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        String code = req.getParameter("code");
        Variant variant = VariantUtil.fromCode(code);
        
        // Используем геттеры (с get)
        req.getSession(true).setAttribute("code", variant.getCode());
        req.getSession(true).setAttribute("digits", variant.getDigits());
        req.getSession(true).setAttribute("last4", variant.getLast4());
        req.getSession(true).setAttribute("last2", variant.getLast2());
        req.getSession(true).setAttribute("sum", variant.getSum());
        req.getSession(true).setAttribute("seed", variant.getSeed());
        
        // Передаём объект в JSP
        req.setAttribute("variant", variant);
        
        req.getRequestDispatcher("/WEB-INF/jsp/hello.jsp").forward(req, resp);
    }
}