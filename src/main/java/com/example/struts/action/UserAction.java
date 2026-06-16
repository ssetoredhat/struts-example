package com.example.struts.action;

import com.example.struts.form.UserForm;
import org.apache.struts.action.Action;
import org.apache.struts.action.ActionForm;
import org.apache.struts.action.ActionForward;
import org.apache.struts.action.ActionMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * ユーザー登録処理を行うAction
 */
public class UserAction extends Action {

    @Override
    public ActionForward execute(ActionMapping mapping, ActionForm form,
                                HttpServletRequest request, HttpServletResponse response)
            throws Exception {

        UserForm userForm = (UserForm) form;

        // 実際のアプリケーションではここでデータベースに保存などの処理を行う
        // このサンプルではリクエスト属性に設定するのみ
        request.setAttribute("registeredUser", userForm.getUsername());
        request.setAttribute("registeredEmail", userForm.getEmail());

        // 成功ページへフォワード
        return mapping.findForward("success");
    }
}
