package ru.labs.netapps.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ru.labs.netapps.model.Task;

import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class TaskListServlet extends HttpServlet {
    
    // Хранилище: для каждого пользователя - свой список задач
    private static Map<String, List<Task>> userTasks = new HashMap<>();
    
    // Получаем SUM из сессии (для сортировки)
    private int getSumFromSession(HttpServletRequest req) {
        Object sumObj = req.getSession().getAttribute("sum");
        if (sumObj != null) {
            return (int) sumObj;
        }
        return 11; // ваше значение SUM = 11
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Получаем имя текущего пользователя из сессии
        String username = (String) req.getSession().getAttribute("username");
        
        // Проверка авторизации
        if (username == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        // Получаем задачи ТОЛЬКО этого пользователя
        List<Task> userTaskList = userTasks.getOrDefault(username, new ArrayList<>());
        
        // СОРТИРОВКА ПО ВАРИАНТУ
        int sum = getSumFromSession(req);
        
        if (sum % 2 == 0) {
            // ЧЁТНОЕ число - сортируем по названию (title)
            userTaskList.sort((t1, t2) -> t1.getTitle().compareTo(t2.getTitle()));
            req.setAttribute("sortRule", "по названию (SUM чётное = " + sum + ")");
        } else {
            // НЕЧЁТНОЕ число - сортируем по дате (новые сверху)
            userTaskList.sort((t1, t2) -> t2.getCreatedAt().compareTo(t1.getCreatedAt()));
            req.setAttribute("sortRule", "по дате создания (SUM нечётное = " + sum + ")");
        }
        
        // Передаём в JSP
        req.setAttribute("username", username);
        req.setAttribute("tasks", userTaskList);
        
        // Показываем страницу
        req.getRequestDispatcher("/WEB-INF/jsp/task_list.jsp")
           .forward(req, resp);
    }
    
    // Добавить задачу для конкретного пользователя
    public static void addTask(String username, String title, String description) {
        List<Task> tasks = userTasks.get(username);
        
        if (tasks == null) {
            tasks = new ArrayList<>();
            userTasks.put(username, tasks);
        }
        
        tasks.add(new Task(title, description));
    }
}