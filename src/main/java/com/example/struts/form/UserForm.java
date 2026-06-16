package com.example.struts.form;

import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionMapping;
import org.apache.struts.action.ActionErrors;
import org.apache.struts.action.ActionMessage;

import javax.servlet.http.HttpServletRequest;

/**
 * ユーザー登録用のActionForm
 */
public class UserForm extends ActionForm {

    private String username;
    private String email;
    private String password;
    private String confirmPassword;

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getConfirmPassword() {
        return confirmPassword;
    }

    public void setConfirmPassword(String confirmPassword) {
        this.confirmPassword = confirmPassword;
    }

    @Override
    public void reset(ActionMapping mapping, HttpServletRequest request) {
        this.username = null;
        this.email = null;
        this.password = null;
        this.confirmPassword = null;
    }

    @Override
    public ActionErrors validate(ActionMapping mapping, HttpServletRequest request) {
        ActionErrors errors = new ActionErrors();

        // ユーザー名の検証
        if (username == null || username.trim().isEmpty()) {
            errors.add("username", new ActionMessage("error.username.required"));
        } else if (username.length() < 3) {
            errors.add("username", new ActionMessage("error.username.minlength"));
        }

        // メールアドレスの検証
        if (email == null || email.trim().isEmpty()) {
            errors.add("email", new ActionMessage("error.email.required"));
        } else if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            errors.add("email", new ActionMessage("error.email.invalid"));
        }

        // パスワードの検証
        if (password == null || password.isEmpty()) {
            errors.add("password", new ActionMessage("error.password.required"));
        } else if (password.length() < 6) {
            errors.add("password", new ActionMessage("error.password.minlength"));
        }

        // パスワード確認の検証
        if (confirmPassword == null || confirmPassword.isEmpty()) {
            errors.add("confirmPassword", new ActionMessage("error.confirmPassword.required"));
        } else if (!password.equals(confirmPassword)) {
            errors.add("confirmPassword", new ActionMessage("error.password.mismatch"));
        }

        return errors;
    }
}
