<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DB_Connect" %>
<%@ page import="com.entity.User" %>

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

<%
User u=(User)session.getAttribute("userobj");
%>


<%@include file="all_component/navbar.jsp" %>
<div class="container">
    <div class="row ">
        <%
          String ch = request.getParameter("ch");
        BookDAOImpl dao2 = new BookDAOImpl(DB_Connect.getConn());
        List<BookDtls> list2 = dao2.getBookBySearch(ch);
        for(BookDtls b : list2){
        %>
        <div class="col-md-3 mb-4">
            <div class="card crd-ho h-100">
                <div class="card-body text-center">
                    <img src="book/<%=b.getPhotoName() %>" 
                         class="img-fluid img-thumbnail mb-2" 
                         alt="<%=b.getBookName() %>">
                    <h5><%=b.getBookName() %></h5>
                    <p><%=b.getAuthor() %></p>
                    <p>Category: <%=b.getBookCategory() %></p>

                    <div class="d-flex justify-content-center gap-2">
                        <%
                        if(b.getBookCategory().equals("Old")) {
                        %>
                            <a href="view_books.jsp?bid=<%=b.getBookId() %>"  class="btn btn-success btn-sm">View Details</a>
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
                            
                            <a href= "view_books.jsp?bid=<%=b.getBookId() %>"  class="btn btn-success btn-sm">View Details</a>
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
</div>

</body>
</html>