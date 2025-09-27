package com.user.servlet;

import java.io.IOException;
import com.DAO.UserDAOImpl;
import com.DB.DB_Connect;
import com.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        try {
            UserDAOImpl dao = new UserDAOImpl(DB_Connect.getConn());
            HttpSession session = req.getSession();

            String email = req.getParameter("email");
            String password = req.getParameter("password");

          
            if ("admin@gmail.com".equals(email) && "admin".equals(password)) {
            	
            	User us = new User();
            	us.setName("Amrita Singh");
            	  us.setEmail("as5667287@gmail.com");
            	    us.setPhno("9667971282"); 
            	    us.setAddress("Admin HQ");
            	    us.setLandmark("14th Avenue");
            	    us.setCity("Greater Noida");
            	    us.setState("Greater Noida");
            	    us.setPincode("110001");
            	session.setAttribute("userobj", us);
                resp.sendRedirect("admin/home.jsp");
               
///
            }else {
               
   

            // Normal user login
            User us = dao.login(email, password);
            if (us != null) {
                session.setAttribute("userobj",us);
                resp.sendRedirect("index.jsp");

              
                } else {
                    session.setAttribute("failedMsg","Email & Password Invalid");
                    resp.sendRedirect("login.jsp");
                   
                }
         
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
