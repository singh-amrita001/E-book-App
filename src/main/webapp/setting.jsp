<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<%@include file="all_component/allCss.jsp"%>

<style type="text/css">

a{
text-decoration: none;
color: black;
}
a:hover{
text-decoration: none;

}
.card {
  min-height: 220px;
}



</style>

</head>
<body style="background-color: #f7f7f7;">

<c:if test="${empty userobj }">
<c:redirect url="login.jsp"></c:redirect>
</c:if>



	<%@include file="all_component/navbar.jsp"%>

   	<div class="container p-5">

    <h3 class="text-center">Hello, ${userobj.name}</h3>

    <!-- Row 1: First 3 cards -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <a href="sell_book.jsp" class="text-decoration-none">
                <div class="card h-100 shadow-sm text-center">
                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="text-primary mb-3">
                            <i class="fa-solid fa-book-open fa-3x"></i>
                        </div>
                        <h5 class="fw-bold">Sell Old Book</h5>
                        <p class="text-muted">List your old books</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="old_book.jsp" class="text-decoration-none">
                <div class="card h-100 shadow-sm text-center">
                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="text-primary mb-3">
                            <i class="fa-solid fa-book fa-3x"></i>
                        </div>
                        <h5 class="fw-bold">Old Book</h5>
                        <p class="text-muted">Browse available books</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="edit_profile.jsp" class="text-decoration-none">
                <div class="card h-100 shadow-sm text-center">
                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="text-primary mb-3">
                            <i class="fa-solid fa-user-shield fa-3x"></i>
                        </div>
                        <h5 class="fw-bold">Login & Security</h5>
                        <p class="text-muted">Edit Profile</p>
                    </div>
                </div>
            </a>
        </div>
    </div>

    <!-- Row 2: Next 2 cards -->
    <div class="row g-4 justify-content-center">
        <div class="col-md-4">
            <a href="order.jsp" class="text-decoration-none">
                <div class="card h-100 shadow-sm text-center">
                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="text-danger mb-3">
                            <i class="fa-solid fa-box-open fa-3x"></i>
                        </div>
                        <h5 class="fw-bold">My Orders</h5>
                        <p class="text-muted">Track Your Order</p>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="helpline.jsp" class="text-decoration-none">
                <div class="card h-100 shadow-sm text-center">
                    <div class="card-body d-flex flex-column justify-content-center">
                        <div class="text-primary mb-3">
                            <i class="fas fa-headset fa-3x"></i>
                        </div>
                        <h5 class="fw-bold">Help Center</h5>
                        <p class="text-muted">24×7 Service</p>
                    </div>
                </div>
            </a>
        </div>
    </div>
</div>
   	
			
		
	<div style="margin-top:310px">
<%@include file="all_component/footer.jsp" %>
</div>
</body>
</html>