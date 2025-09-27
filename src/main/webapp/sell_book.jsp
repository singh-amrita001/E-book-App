<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
      <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
      
    <%@ page import="java.sql.Connection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="all_component/allCss.jsp"%>

</head>
<body style="background-color: #f0f1f2;">

<c:if test="${empty userobj }">
<c:redirect url = "login.jsp"/>
</c:if>





<%@include file="all_component/navbar.jsp" %>

<div class="container d-flex justify-content-center align-items-center" >
<div class="col-md- offset-md-1">
<div class="card shadow" style="min-height: 500px;">
<div class="card-body">

<h5 class="text-center text-primary p-1">Sell Old Book</h5>

<c:if test ="${not empty succMsg }">
<p class="text-center text-success">${succMsg }</p>
<c:remove var ="succMsg" scope="session"/>
</c:if>

<c:if test ="${not empty failedMsg }">
<p class="text-center text-danger">${failedMsg }</p>
<c:remove var ="failedMsg" scope="session"/>
</c:if>


<form action="add_old_book" method="post"
enctype="multipart/form-data">

<input type="hidden" value="${userobj.email }" name="user">

  <div class="mb-3">
    <label for="exampleInputEmail1" class="form-label">Book Name*</label>
    <input name="bname" type="Text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp">
    
  </div>
  <div class="mb-3">
    <label for="exampleInputPassword1" class="form-label">Author Name*</label>
    <input name="author" type="Text" class="form-control" id="exampleInputPassword1">
  </div>
 
   <div class="mb-3">
    <label for="exampleInputPassword1" class="form-label">Price*</label>
    <input name="price" type="number" class="form-control" id="exampleInputPassword1">
  </div>
  

<div class="mb-3">
  <label for="formFile" class="form-label">Upload Photo</label>
  <input name="bimg" class="form-control form-control-sm" type="file" id="formFile" style="border:none;">
</div>

   <button type="submit" class="btn btn-primary">Sell</button>
  
  
</form>


</div>
</div>
</div>
</div>

</body>
</html>