<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"  isELIgnored="false"
	import="java.util.*, com.DAO.BookOrderImpl, com.DB.DB_Connect, com.entity.Book_Order, com.entity.User"%>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: All Orders</title>
<%@include file="allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2">

	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>


	<%@include file="navbar.jsp"%>
	<div class="container">
		<div class="table table-striped">
			<h3 class="text-center">Hello Admin</h3>
			<table class="table table-striped">
				<thead class="bg-primary text-white">
					<tr>
						<th scope="col">Order Id</th>
						<th scope="col">Name</th>
						<th scope="col">Email</th>
						<th scope="col">Address</th>
						<th scope="col">Ph No</th>
						<th scope="col">Book Name</th>
						<th scope="col">Author</th>
						<th scope="col">Price</th>
						<th scope="col">Payment Type</th>
					</tr>
				</thead>
				<tbody>
			<%
			BookOrderImpl dao = new BookOrderImpl(DB_Connect.getConn());
			List<Book_Order> blist  = dao.getAllOrder();
			for(Book_Order b:blist)
				
			{%>
			
			
			<tr>
				<th scope="row"><%=b.getOrderId()%></th>
						<td><%=b.getUserName()%></td>
						<td><%=b.getEmail() %></td>
						<td><%=b.getFulladd() %></td>
						<td><%=b.getPhno() %></td>
						<td><%=b.getBookName()%></td>
						<td><%=b.getAuthor()%></td>
						<td><%=b.getPrice()%></td>
						<td><%=b.getPaymentType()%></td>
			
					</tr>
			
			<%
			
			}
			
			
			%>
				
				
				
				
					
          </tbody>
</table>

</div>
	</div>
	<div style="margin-top:130px">
	<%@include file="footer.jsp" %>
	</div>
	
</body>
</html>