<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"
	import="java.util.*, com.DAO.BookOrderImpl, com.DB.DB_Connect, com.entity.Book_Order, com.entity.User"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>




<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: All Orders</title>
<%@include file="../all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2">

	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>


	<%@include file="../all_component/navbar.jsp"%>


	<div class="container">
		<div class="table table-striped">

			<h3 class="text-center text-primary">Your Order</h3>

			<table class="table table-striped">
				<thead class="bg-primary text-white">
					<tr>
						<th scope="col">Order Id</th>
						<th scope="col">Name</th>
                        <th scope="col">Book Name</th>
						<th scope="col">Author</th>
						<th scope="col">Price</th>
						<th scope="col">Payment Type</th>
					</tr>
				</thead>
				<tbody>

					<%
					User u = (User) session.getAttribute("userobj");
					BookOrderImpl dao = new BookOrderImpl(DB_Connect.getConn());
					List<Book_Order> blist = dao.getBook(u.getEmail());

					for (Book_Order b : blist) {
					%>
					<tr>
						<th scope="row"><%=b.getOrderId()%></th>
						<td><%=b.getUserName()%></td>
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

</body>
</html>