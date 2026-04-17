<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%-- Khai báo thư viện JSTL Core để sử dụng vòng lặp và điều kiện --%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <%-- JSP Comment: Ghi chú này sẽ không bị gửi về trình duyệt --%>
    <title>Báo cáo điểm</title>
</head>
<body>

<%-- Sử dụng EL để lấy dữ liệu từ Model --%>
<h1>${reportTitle}</h1>

<table border="1" cellpadding="10">
    <thead>
        <tr>
            <th>STT</th>
            <th>Họ tên</th>
            <th>Điểm</th>
            <th>Xếp loại</th>
        </tr>
    </thead>
    <tbody>
        <%-- Dùng JSTL c:forEach thay cho vòng lặp for Java --%>
        <c:forEach var="student" items="${studentList}" varStatus="status">
            <tr>
                <td>${status.count}</td>
                
                <%-- Dùng c:out để chống tấn công XSS --%>
                <td><c:out value="${student.fullName}" /></td>
                
                <td>${student.score}</td>
                
                <td>
                    <%-- Dùng c:choose để xử lý logic hiển thị xếp loại --%>
                    <c:choose>
                        <c:when test="${student.score >= 90}">Xuất sắc</c:when>
                        <c:when test="${student.score >= 80}">Giỏi</c:when>
                        <c:when test="${student.score >= 70}">Khá</c:when>
                        <c:when test="${student.score >= 50}">Trung bình</c:when>
                        <c:otherwise>Yếu</c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>