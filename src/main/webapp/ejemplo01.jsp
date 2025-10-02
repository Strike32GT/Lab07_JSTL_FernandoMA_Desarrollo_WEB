<%--
  Created by IntelliJ IDEA.
  User: strike32
  Date: 1/10/25
  Time: 11:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>Calculadora JSP</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="container mt-5">
    <h2 class="mb-4">Calculadora JSP con JSTL</h2>
    <form method="post" class="mb-4">
        <div class="row mb-3">
            <div class="col">
                <input type="number" name="num1" class="form-control" placeholder="Numero 1" required />
            </div>
            <div class="col">
                <input type="number" name="num2" class="form-control" placeholder="Numero 2" required />
            </div>

            <div class="col">
                <select name="operacion" class="form-select">
                    <option value="sumar">Sumar</option>
                    <option value="restar">Restar</option>
                    <option value="multiplicar">Multiplicar</option>
                    <option value="dividir">Dividir</option>
                </select>
            </div>
            <div class="col">
                <button type="submit" class="btn btn-primary">Calcular</button>
            </div>
        </div>
    </form>

    <fmt:parseNumber var="n1" type="number" value="${param.num1}" />
    <fmt:parseNumber var="n2" type="number" value="${param.num2}" />
    <c:set var="op" value="${param.operacion}"/>

    <c:if test="${not empty n1 and not empty n2 and not empty op}">
        <c:set var="resultado" value="0"/>
    <c:choose>
        <c:when test="${op=='sumar'}">
            <c:set var="resultado" value="${n1 + n2}"/>
        </c:when>

        <c:when test="${op=='restar'}">
            <c:set var="resultado" value="${n1 - n2}"/>
        </c:when>

        <c:when test="${op=='multiplicar'}">
            <c:set var="resultado" value="${n1 * n2}"/>
        </c:when>

        <c:when test="${op=='dividir'}">
            <c:if test="${n2 != 0}">
                <c:set var="resultado" value="${n1 / n2}"/>
            </c:if>
        </c:when>
    </c:choose>
        <div class="alert alert-success">
            <strong>Resultado:</strong>
                ${n1}
            <c:choose>
                <c:when test="${op =='sumar'}">+</c:when>
                <c:when test="${op =='restar'}">-</c:when>
                <c:when test="${op =='multiplicar'}">*</c:when>
                <c:when test="${op =='dividir'}">/</c:when>
            </c:choose>
        ${n2}=<strong>${resultado}</strong>
        </div>

        <c:if test="${op =='dividir' and n2 == 0}">
            <div class="alert alert-danger">No se puede dividir entre 0</div>
        </c:if>
    </c:if>
</body>
</html>
