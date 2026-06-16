package com.example.jsf.bean;

import jakarta.enterprise.context.RequestScoped;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.inject.Named;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

@Named
@RequestScoped
public class UserBean {

    @NotBlank(message = "ユーザー名は必須です")
    @Size(min = 3, message = "ユーザー名は3文字以上で入力してください")
    private String username;

    @NotBlank(message = "メールアドレスは必須です")
    @Email(message = "有効なメールアドレスを入力してください")
    private String email;

    @NotBlank(message = "パスワードは必須です")
    @Size(min = 6, message = "パスワードは6文字以上で入力してください")
    private String password;

    @NotBlank(message = "パスワード確認は必須です")
    private String confirmPassword;

    private String registeredUser;
    private String registeredEmail;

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

    public String getRegisteredUser() {
        return registeredUser;
    }

    public String getRegisteredEmail() {
        return registeredEmail;
    }

    public String register() {
        if (!password.equals(confirmPassword)) {
            FacesContext.getCurrentInstance().addMessage("confirmPassword",
                new FacesMessage(FacesMessage.SEVERITY_ERROR,
                    "パスワードが一致しません",
                    "パスワードとパスワード確認が一致しません"));
            return null;
        }

        this.registeredUser = username;
        this.registeredEmail = email;

        return "success?faces-redirect=true";
    }

    public String reset() {
        this.username = null;
        this.email = null;
        this.password = null;
        this.confirmPassword = null;
        return null;
    }
}
