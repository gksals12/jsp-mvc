<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@page import="com.app.vo.ProductVO"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>상품 목록</title>
</head>
<body>
	<%-- <h1>도착</h1>
	<%
		List<ProductVO> products = (List<ProductVO>)request.getAttribute("products"); 
	%>
	<table>
		<tr>
			<th>상품 번호</th>
			<th>상품 이름</th>
			<th>상품 가격</th>
			<th>상품 재고</th>
		</tr>
		<% 
			for(int i = 0; i < products.size(); i++){
		%>
		<tr>
			<td><%=products.get(i).getId() %></td>
			<td>
				<a href="/mvc/read.product?id=<%=products.get(i).getId() %>"><%=products.get(i).getProductName() %></a>
			</td>
			<td><%=products.get(i).getProductPrice() %></td>
			<td><%=products.get(i).getProductStock() %></td>
		</tr>
		<%		
			}
		%>
	</table>
	<div>
			<a href="/mvc/write.product">상품등록</a>
		</div> --%>
	<table>
		<tr>
			<th>상품 번호</th>
			<th>상품 이름</th>
			<th>상품 가격</th>
			<th>상품 재고</th>
		</tr>
		<c:forEach var="product" items="${products}">
			<tr>
				<td><c:out value="${product.getId()}"></c:out></td>
				<td>
					<a href="/mvc/read.product?id=${product.id}">
						<c:out value="${product.getProductName()}"></c:out>
					</a>
				</td>
				<td><c:out value="${product.getProductPrice()}"></c:out></td>
				<td><c:out value="${product.getProductStock()}"></c:out></td>
			</tr>
		</c:forEach>
	</table>
	<div>
		<a href="/mvc/write.product">상품등록</a>
	</div>	
</body>
<script type="text/javascript">
/* 	console.log("${products}"); */
/* 	console.log(${productsJSON}); */
	const products = JSON.parse(`${productsJSON}`)
	const table = document.querySelector("table")
	
	products.forEach((product) => {
 		console.log("상품명" + product.productName)
 		table.innerHTML += (
 			"<tr>" +
 				"<td>" + product.id + "</td>" +
 				"<td>" + product.productName + "</td>" +
 				"<td>" + product.productPrice + "</td>" +
 				"<td>" + product.productStock + "</td>" +
 			"</tr>"
 		)
 	})
</script>
</html>