<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Khai Báo Thông Tin Tốt Nghiệp</title>
    <style> .error { color: red; font-size: 0.9em; } </style>
</head>
<body>
    <h2>Khai Báo Thông Tin Sinh Viên và Tốt Nghiệp</h2>
    
    <c:if test="${param.success != null}">
        <p style="color: green;">Khai báo thông tin thành công!</p>
    </c:if>

    <form:form action="register" method="post" modelAttribute="registrationDTO">
        
        <fieldset>
            <legend>Thông Tin Cá Nhân</legend>
            
            <label>Số CMND (*):</label>
            <form:input path="soCMND" />
            <form:errors path="soCMND" cssClass="error"/><br/>

            <label>Họ Tên:</label>
            <form:input path="hoTen" /><br/>
            
            <label>Email:</label>
            <form:input path="email" /><br/>
            
            <label>Số Điện Thoại:</label>
            <form:input path="soDT" /><br/>

            <label>Địa Chỉ:</label>
            <form:input path="diaChi" /><br/>
        </fieldset>
        
        <fieldset>
            <legend>Thông Tin Tốt Nghiệp</legend>

            <label>Trường Tốt Nghiệp (*):</label>
            <form:select path="maTruong">
                <form:option value="" label="-- Chọn Trường --"/>
                <form:options items="${truongs}" itemValue="maTruong" itemLabel="tenTruong"/> 
            </form:select>
            <form:errors path="maTruong" cssClass="error"/><br/>

            <label>Ngành Tốt Nghiệp (*):</label>
            <form:select path="maNganh">
                <form:option value="" label="-- Chọn Ngành --"/>
                <form:options items="${nganhs}" itemValue="maNganh" itemLabel="tenNganh"/>
            </form:select>
            <form:errors path="maNganh" cssClass="error"/><br/>
            
            <label>Hệ Tốt Nghiệp:</label>
            <form:input path="heTN" /><br/>
            
            <label>Ngày Tốt Nghiệp (*):</label>
            <form:input type="date" path="ngayTN" />
            <form:errors path="ngayTN" cssClass="error"/><br/>
            
            <label>Loại Tốt Nghiệp:</label>
            <form:input path="loaiTN" /><br/>
        </fieldset>
        
        <input type="submit" value="Khai Báo"/>
    </form:form>
</body>
</html>