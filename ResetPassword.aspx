<%@ Page Title="EcoWaste - Reset Password" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="ResetPassword.aspx.cs" Inherits="E_Waste.ResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
 
        .reset-modal {
            max-width: 480px;
            margin: 60px auto;
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: 1px solid #e5e7eb;
            text-align: center;
        }

        .lock-icon {
            width: 54px;
            height: 54px;
            background: #e8f5e9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            color: #1b6938;
        }

        .reset-modal h2 {
            font-size: 24px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 8px;
        }

        .reset-modal p {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 28px;
        }

        .form-group {
            text-align: left;
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .btn-save-pwd {
            width: 100%;
            padding: 14px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 10px;
            margin-bottom: 16px;
            transition: background 0.2s;
        }

        .btn-save-pwd:hover {
            background: #14532d;
        }

        .back-login {
            display: inline-block;
            color: #374151;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="reset-modal">
        <div class="lock-icon">
            <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
        </div>
        <h2>Reset Your Password</h2>
        <p>Your identity has been verified. Enter your new password below to update your account.</p>

        <!-- New Password -->
        <div class="form-group">
            <label class="form-label">New Password</label>
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" 
                ErrorMessage="New Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgReset"></asp:RequiredFieldValidator>
        </div>

        <!-- Confirm Password -->
        <div class="form-group">
            <label class="form-label">Confirm New Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter new password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" 
                ErrorMessage="Confirm Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgReset"></asp:RequiredFieldValidator>
            <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" 
                ErrorMessage="Passwords do not match." CssClass="val-error" Display="Dynamic" ValidationGroup="vgReset"></asp:CompareValidator>
        </div>

        <asp:Button ID="btnSavePassword" runat="server" Text="SAVE NEW PASSWORD" CssClass="btn-save-pwd" 
            ValidationGroup="vgReset" OnClick="btnSavePassword_Click" />

        <div>
            <a href="Login.aspx" class="back-login">← Back to Login</a>
        </div>
    </div>
</asp:Content>
