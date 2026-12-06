package com.mp4.cart.listener;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.concurrent.atomic.AtomicInteger;
import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    private static final String DATE_TIME_PATTERN = "MMMM dd, yyyy hh:mm:ss a";
    private static final DateTimeFormatter DATE_TIME_FORMATTER =
            DateTimeFormatter.ofPattern(DATE_TIME_PATTERN);

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        context.setAttribute("visitorCount", new AtomicInteger(0));
        context.setAttribute("appStartTime", LocalDateTime.now().format(DATE_TIME_FORMATTER));
        context.setAttribute("dateTimePattern", DATE_TIME_PATTERN);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        context.removeAttribute("visitorCount");
        context.removeAttribute("appStartTime");
    }
}