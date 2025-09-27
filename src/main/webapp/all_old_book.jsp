<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DB_Connect" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Book</title>
<%@include file="all_component/allCss.jsp" %>
</head>
<style type ="text/css">
.crd-ho:hover {
    background-color: #fcf7f7;
    transition: 0.3s ease-in-out; 
}       

.card-body img {
    width: 200px;
    height: 220px;
    object-fit: cover;
}


</style>
<body>
<%@include file="all_component/navbar.jsp" %>
<div class="container">
    <div class="row ">
       
      <%
      BookDAOImpl dao = new BookDAOImpl(DB_Connect.getConn());
      List<BookDtls> list = dao.getAllOldBook();
   
      for(BookDtls b : list){
      %>
    
        
        <div class="col-md-3">
            <div class="card crd-ho">
                <div class="card-body text-center">
                    <img alt="" src="book/<%=b.getPhotoName() %>" 
                         style="width:250px; height:250px" 
                         class="img-thumbnail">
                     <p><%=b.getBookName() %></p>
                <p><%=b.getAuthor() %></p>
                <p>Categories: <%=b.getBookCategory() %></p>
                    <div class="d-flex justify-content-center">
                    <a href="view_books.jsp?bid=<%=b.getBookId() %>" 
                    class="btn btn-success btn-sm me-1">View Details</a>
                        
                     <a href="#" class="btn btn-danger btn-sm"><%=b.getPrice() %>
                        <i class="fa-solid fa-indian-rupee-sign"></i></a>
                    </div>
                </div>
            </div>
        </div>
        
        
     <% 
      }
     %>
           
      
    </div>
</div>

</body>
</html>