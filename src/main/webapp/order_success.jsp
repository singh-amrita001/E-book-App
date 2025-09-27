<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="all_component/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
<%@include file="all_component/navbar.jsp" %>

<div class="container d-flex justify-content-center align-items-center mt-5" style="min-height: 80vh;">
  <div class="card shadow-lg p-5 text-center" style="max-width: 600px; border-radius: 20px;">
    
    <div class="mb-4">
      <i class="fa-solid fa-circle-check text-success" style="font-size: 5rem;"></i>
    </div>

    <h1 class="fw-bold text-success">Thank You!</h1>
    <h3 class="mt-2">Your Order Was Successful 🎉</h3>
    <p class="mt-3 text-muted">
      Within <strong>7 days</strong>, your product will be delivered to your address.
    </p>

    <div class="mt-4">
      <a href="index.jsp" class="btn btn-primary btn-lg px-4 me-2">Home</a>
      <a href="order.jsp" class="btn btn-danger btn-lg px-4">View Order</a>
    </div>

  </div>
</div>




</body>
</html>