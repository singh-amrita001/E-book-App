<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.sql.Connection" %>
<%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DB_Connect" %>
<%@ page import="com.entity.User" %>


 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ebook: Index</title>

<%@include file="all_component/allCss.jsp" %>

<style type="text/css">
.back-img {
    background: url("img/b.jpg");
    height: 50vh;
    width: 100%;
    background-repeat: no-repeat;
    background-size: cover;
}
.crd-ho:hover {
    background-color: #fcf7f7;
}
</style>
</head>
<body style="background-color: #f7f7f7;">

<%
User u=(User)session.getAttribute("userobj");
%>





<%@include file="all_component/navbar.jsp" %>

<div class="container-fluid back-img">
    <h2 class="text-center text-danger">EBook Management System</h2>
</div>




<!-- Start Recent Book -->
<div class="container">
    <h3 class="text-center">Recent Book</h3>
    <div class="row">
        <%
        BookDAOImpl dao2 = new BookDAOImpl(DB_Connect.getConn());
        List<BookDtls> list2 = dao2.getRecentBooks();
        for(BookDtls b : list2){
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
                        <%
                        if(b.getBookCategory().equals("Old")) {
                        %>
                            <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm me-1">View Details</a>
                            <a href="#" class="btn btn-danger btn-sm">
                                <%=b.getPrice() %> <i class="fa-solid fa-indian-rupee-sign"></i>
                            </a>
                        <%
                        } else {
                        %>
                     
                        
                          <% 
                    if( u == null){
                    %>
                    	 <a href="login.jsp" class="btn btn-danger btn-sm me-1">
                            <i class="fa-solid fa-cart-arrow-down"></i> Add Cart
                        </a>
                    <%
                    
                    }else{
                    	%>
                    	
                        <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm me-1">
                            <i class="fa-solid fa-cart-arrow-down"></i> Add Cart
                        </a>
                     <% 
                    }
                     %>
                    
                        <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm me-1">View Details</a>
                            <a href="#" class="btn btn-danger btn-sm">
                                <%=b.getPrice() %> <i class="fa-solid fa-indian-rupee-sign"></i>
                            </a>
                        <%
                        }
                        %>
                    </div>
                </div>
            </div>
        </div>
        <%
        }
        %>
    </div>

    <div class="text-center mt-2">
        <a href="all_recent_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
    </div>
</div>
<!-- End Recent Book -->

<hr>


<!-- Start New Book -->
 <div class="container">
    <h3 class="text-center">New Book</h3>
    <div class="row">
      
      <%
      BookDAOImpl dao = new BookDAOImpl(DB_Connect.getConn());
      List<BookDtls> list = dao.getNewBook();
   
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
                    
                    
                    <% 
                    if(u==null){
                    %>
                    	 <a href="login.jsp" class="btn btn-danger btn-sm me-1">
                            <i class="fa-solid fa-cart-arrow-down"></i> Add Cart
                        </a>
                    <%
                    
                    }else{
                    	%>
                    	
                        <a href="cart?bid=<%=b.getBookId()%>&&uid=<%=u.getId()%>" class="btn btn-danger btn-sm me-1">
                            <i class="fa-solid fa-cart-arrow-down"></i> Add Cart
                        </a>
                     <% 
                    }
                     %>
                    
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

    <div class="text-center mt-2">
        <a href="all_new_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
    </div>
</div>
<!-- End New Book -->

<hr>


<!-- Start Old Book -->
<div class="container">
    <h3 class="text-center">Old Book</h3>
    <div class="row">

        <%
      BookDAOImpl dao3 = new BookDAOImpl(DB_Connect.getConn());
      List<BookDtls> list3 = dao3.getOldBooks();
   
      for(BookDtls b : list3){
      %>
      <div class="col-md-3">
            <div class="card crd-ho">
                <div class="card-body text-center">
                    <img alt="" src="book/<%=b.getPhotoName() %>" 
                         style="width:250px; height:250px" 
                         class="img-thumbnail">
                    <p><%=b.getBookName() %></p>
                    <p><%=b.getAuthor() %></p>
                    <p><%=b.getBookCategory() %></p>
                    
                    <div class="d-flex justify-content-center">
                      
                        <a href="view_books.jsp?bid=<%=b.getBookId() %>" class="btn btn-success btn-sm me-1">View Details</a>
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

    <div class="text-center mt-2">
        <a href="all_old_book.jsp" class="btn btn-danger btn-sm text-white">View All</a>
    </div>
</div>
<!-- End Old Book -->

<hr>


<%@include file="all_component/footer.jsp" %>

</body>
</html>
