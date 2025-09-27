<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: Add Books</title>
<%@include file="allCss.jsp" %>
</head>
<body style="background-color: #f0f2f2;">

<%@include file="navbar.jsp" %>
<c:if test="${empty userobj }">
<c:redirect url ="../login.jsp"/>
</c:if>
<div class="container">
<div class ="row">
<div class= "col-md-5 mt-2 offset-md-4">
<div class="card">
<div class="card-body">
<h4 class="text-center">Add Books</h4>

<c:if test ="${not empty succMsg }">
<p class="text-center text-success">${succMsg }</p>
<c:remove var ="succMsg" scope="session"/>
</c:if>

<c:if test ="${not empty failedMsg }">
<p class="text-center text-danger">${failedMsg }</p>
<c:remove var ="failedMsg" scope="session"/>
</c:if>




<form action="../add_books" method="post"
enctype="multipart/form-data">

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
  
  <div class="col-12 mb-3">
    <label for="inputState" class="form-label">Book Categories</label>
    <select id="inputState" name="categories" class="form-select">
          <option value="" selected disabled style="color: #999;">--select--</option>
      <option value="New">New Book</option>
    </select>
  </div>
  
  <div class="col-12 mb-3">
    <label for="inputState" class="form-label">Book Status</label>
    <select id="inputState" name="bstatus" class="form-select">
    <option value="" selected disabled style="color: #999;">--select--</option>
      <option value="Active">Active</option>
      <option value="Inactive">Inactive</option>
    </select>
  </div>
<div class="mb-3">
  <label for="formFile" class="form-label">Upload Photo</label>
  <input name="bimg" class="form-control form-control-sm" type="file" id="formFile" style="border:none;">
</div>

   <button type="submit" class="btn btn-primary">Add</button>
  
  
</form>
</div>
</div>

</div>

</div>

</div>
<div style="margin-top:100px">
<%@include file ="footer.jsp" %></div>

</body>
</html>