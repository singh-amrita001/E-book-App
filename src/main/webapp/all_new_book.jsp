<%@page import="com.entity.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ page import="java.util.List" %>
<%@ page import="com.DAO.BookDAOImpl" %>
<%@ page import="com.entity.BookDtls" %>
<%@ page import="com.DB.DB_Connect" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Book</title>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<%@include file="all_component/allCss.jsp" %>
</head>
<style type="text/css">
.crd-ho:hover {
    background-color: #fcf7f7;
    transition: 0.3s ease-in-out;
}       

.card-body img {
    width: 200px;
    height: 220px;
    object-fit: cover;
}

#toast {
    min-width: 300px;
    position: fixed;
    bottom: 30px;
    left: 50%;
    margin-left: -125px;
    background: #333;
    padding: 10px;
    color: white;
    text-align: center;
    z-index: 1;
    font-size: 18px;
    visibility: hidden;
    box-shadow: 0px 0px 100px #000;
}

#toast.display {
    visibility: visible;
    animation: fadeIn 0.5s, fadeOut 0.5s 2.5s;
}

@keyframes fadeIn {
    from { bottom: 0; opacity: 0; }
    to { bottom: 30px; opacity: 1; }
}
@keyframes fadeOut {
    from { bottom: 30px; opacity: 1; }
    to { bottom: 0; opacity: 0; }
}
</style>
<body>


<%
User u=(User)session.getAttribute("userobj");
%>



<c:if test="${not empty addCart }">

<div id ="toast">${addCart}</div>
<script type="text/javascript">
 function showToast(content) {
     $('#toast').addClass("display");
     $('#toast').html(content);
     setTimeout(()=>{
         $("#toast").removeClass("display");
     },2000)
 }

 showToast("${addCart}");
</script>


<c:remove var="addCart" scope="session"/>




</c:if>






<%@include file="all_component/navbar.jsp" %>
<div class="container">
    <div class="row ">
       
      <%
      BookDAOImpl dao = new BookDAOImpl(DB_Connect.getConn());
      List<BookDtls> list = dao.getAllNewBook();
   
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
                    if(u == null){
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
                        
                        <a href= "view_books.jsp?bid=<%=b.getBookId() %>"  class="btn btn-success btn-sm me-1">View Details</a>
                        
                        <a
                         href="#" class="btn btn-danger btn-sm"><%=b.getPrice() %>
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