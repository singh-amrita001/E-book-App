<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.sql.Connection" %>
<%@ page import="java.util.*" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.DB.DB_Connect" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.entity.User" %>

    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User : Old Book</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
<%@include file="all_component/navbar.jsp" %>

  <!-- Success Message -->
          <c:if test="${not empty succMsg}">
        <div class="alert alert-success text-center">
       ${succMsg}
        </div>
            <c:remove var="succMsg" scope="session"/>
          </c:if>



<div class="container my-5">

  <div class="card shadow-lg border-0 rounded-3">
    <div class="card-header bg-primary text-white text-center fs-5 fw-bold">
      User Details
    </div>
    <div class="card-body p-4">
      
      <div class="table-responsive">
        <table class="table table-striped table-hover align-middle">
          <thead class="bg-primary text-white">
            <tr>
              <th scope="col">Book Name</th>
              <th scope="col">Author</th>
              <th scope="col">Price</th>
                <th scope="col">Category</th>
              <th scope="col">Action</th>
            </tr>
          </thead>
          <tbody>
          
          <%
          
          User u =(User)session.getAttribute("userobj");
          if (u == null) {
              response.sendRedirect("login.jsp");
              return;
          }
          String email = u.getEmail();
          
          
          
          BookDAOImpl  dao = new BookDAOImpl(DB_Connect.getConn());
          List<BookDtls> list =dao.getBookByOld(email, "Old");
          for(BookDtls b:list)
       {%>
         
          <tr>
            
              <td><%=b.getBookName() %></td>
              <td><%=b.getAuthor() %></td>
              <td><%=b.getPrice() %></td>
              <td><%=b.getBookCategory()%></td>
        
              <td><a href="delete_old_book?em=<%=email%>&&id=<%=b.getBookId() %>" 
              class="btn btn-sm btn-danger">Delete</a></td>
            </tr>
         
         <%
         }
         %>
          
          
          
         
           
           
          </tbody>
        </table>
      </div>

    </div>
  </div>

</div>


</body>
</html>