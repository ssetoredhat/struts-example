<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登録完了 - Struts Sample</title>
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
            border-bottom: 2px solid #28a745;
            padding-bottom: 10px;
        }
        .success-message {
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
            padding: 15px;
            border-radius: 4px;
            margin: 20px 0;
        }
        .user-info {
            background-color: #f8f9fa;
            padding: 15px;
            border-radius: 4px;
            margin: 20px 0;
        }
        .user-info h3 {
            margin-top: 0;
            color: #495057;
        }
        .user-info p {
            margin: 10px 0;
        }
        .user-info strong {
            color: #212529;
        }
        .action-links {
            margin-top: 20px;
        }
        .action-links a {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            margin-right: 10px;
        }
        .action-links a:hover {
            background-color: #0056b3;
        }
        .icon {
            font-size: 48px;
            color: #28a745;
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="icon">✓</div>
        <h1>登録完了</h1>

        <div class="success-message">
            <bean:message key="message.registration.success"/>
        </div>

        <div class="user-info">
            <h3>登録情報</h3>
            <p><strong>ユーザー名:</strong> <%= request.getAttribute("registeredUser") %></p>
            <p><strong>メールアドレス:</strong> <%= request.getAttribute("registeredEmail") %></p>
        </div>

        <p>ユーザー登録が正常に完了しました。登録いただきありがとうございます。</p>

        <div class="action-links">
            <html:link action="/">トップページへ</html:link>
            <html:link action="/registerForm">新規登録</html:link>
        </div>
    </div>
</body>
</html>
