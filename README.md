# Struts 1.3.10 サンプルアプリケーション

JBoss EAP 6.4上で動作するStruts 1.3.10を使用したユーザー登録アプリケーションです。

## 機能

- ユーザー登録フォーム
- サーバーサイドバリデーション
- エラーメッセージ表示
- 国際化対応（日本語）
- Struts 1.3.10のベストプラクティス実装

## プロジェクト構成

```
struts-sample/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/struts/
│   │   │       ├── action/
│   │   │       │   └── UserAction.java         # ユーザー登録Action
│   │   │       └── form/
│   │   │           └── UserForm.java           # ユーザー登録Form
│   │   ├── resources/
│   │   │   └── ApplicationResources.properties # メッセージリソース
│   │   └── webapp/
│   │       ├── WEB-INF/
│   │       │   ├── web.xml                     # Web設定
│   │       │   └── struts-config.xml           # Struts設定
│   │       ├── index.jsp                        # トップページ
│   │       ├── register.jsp                     # 登録フォーム
│   │       └── success.jsp                      # 登録完了ページ
└── pom.xml                                      # Maven設定
```

## ビルド方法

```bash
mvn clean package
```

ビルド成功後、`target/struts-sample.war`が生成されます。

## デプロイ方法

### JBoss EAP 6.4へのデプロイ

1. JBoss EAP 6.4が起動していることを確認
2. WARファイルをデプロイメントディレクトリにコピー:

```bash
cp target/struts-sample.war $JBOSS_HOME/standalone/deployments/
```

または、Maven JBoss ASプラグインを使用:

```bash
mvn jboss-as:deploy
```

## アクセス方法

デプロイ後、以下のURLにアクセスします:

```
http://localhost:8080/struts-sample/
```

## 動作確認

1. トップページにアクセス
2. 「ユーザー登録」リンクをクリック
3. フォームに情報を入力:
   - ユーザー名: 3文字以上
   - メールアドレス: 有効なメール形式
   - パスワード: 6文字以上
   - パスワード（確認）: パスワードと一致
4. 「登録」ボタンをクリック
5. 登録完了ページが表示されることを確認

## バリデーションルール

- **ユーザー名**: 必須、3文字以上
- **メールアドレス**: 必須、正しいメール形式
- **パスワード**: 必須、6文字以上
- **パスワード（確認）**: 必須、パスワードと一致

## 技術スタック

- **Java**: 1.7+
- **Struts**: 1.3.10
- **Servlet API**: 3.0.1
- **JSP API**: 2.2
- **ビルドツール**: Maven 3+
- **アプリケーションサーバー**: JBoss EAP 6.4

## Struts 1.3.10の主要コンポーネント

### ActionForm
`UserForm.java`でユーザー入力を受け取り、`validate()`メソッドでバリデーションを実行します。

### Action
`UserAction.java`でビジネスロジックを処理し、適切なビューにフォワードします。

### struts-config.xml
ActionとFormBeanのマッピング、フォワード設定を定義します。

### JSPタグライブラリ
- `html:form` - Strutsフォームタグ
- `html:text` - テキスト入力フィールド
- `html:password` - パスワード入力フィールド
- `html:errors` - エラーメッセージ表示
- `bean:message` - 国際化メッセージ表示

## 開発環境

```bash
# ビルド
mvn clean install

# テストのみ実行
mvn test

# ローカルサーバーで実行（Tomcatプラグイン使用の場合）
mvn tomcat7:run
```

## ライセンス

このサンプルアプリケーションは学習目的で作成されています。
