<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
<%@ taglib uri="http://struts.apache.org/tags-bean" prefix="bean" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Struts 1.3.10 Sample</title>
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
        .welcome-message {
            background-color: #e7f3ff;
            padding: 15px;
            border-left: 4px solid #007bff;
            margin: 20px 0;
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
    </style>
</head>
<body>
    <div class="container">
        <h1>Struts 1.3.10 サンプルアプリケーション</h1>

        <div class="welcome-message">
            <bean:message key="message.welcome"/>
        </div>

        <p>このアプリケーションはStruts 1.3.10を使用したシンプルなユーザー登録システムのデモです。</p>

        <h2>機能</h2>
        <ul>
            <li>ユーザー登録フォーム</li>
            <li>入力検証（バリデーション）</li>
            <li>エラーメッセージ表示</li>
            <li>国際化対応（日本語）</li>
        </ul>

        <div class="action-links">
            <html:link action="/registerForm">ユーザー登録</html:link>
        </div>
    </div>
</body>
</html>
