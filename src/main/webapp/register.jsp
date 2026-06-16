<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ユーザー登録 - Struts Sample</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            border-bottom: 2px solid #007bff;
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .error {
            color: #dc3545;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .error ul {
            margin: 0;
            padding-left: 20px;
        }
        .button-group {
            margin-top: 20px;
        }
        input[type="submit"],
        input[type="reset"] {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        input[type="reset"] {
            background-color: #6c757d;
        }
        input[type="reset"]:hover {
            background-color: #545b62;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #007bff;
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>ユーザー登録</h1>

        <!-- エラーメッセージの表示 -->
        <html:errors/>

        <html:form action="/register" focus="username">
            <div class="form-group">
                <label for="username"><bean:message key="label.username"/>:</label>
                <html:text property="username" styleId="username"/>
            </div>

            <div class="form-group">
                <label for="email"><bean:message key="label.email"/>:</label>
                <html:text property="email" styleId="email"/>
            </div>

            <div class="form-group">
                <label for="password"><bean:message key="label.password"/>:</label>
                <html:password property="password" styleId="password" redisplay="false"/>
            </div>

            <div class="form-group">
                <label for="confirmPassword"><bean:message key="label.confirmPassword"/>:</label>
                <html:password property="confirmPassword" styleId="confirmPassword" redisplay="false"/>
            </div>

            <div class="button-group">
                <html:submit><bean:message key="label.submit"/></html:submit>
                <html:reset><bean:message key="label.reset"/></html:reset>
            </div>
        </html:form>

        <html:link action="/" styleClass="back-link">← トップページに戻る</html:link>
    </div>
</body>
</html>
