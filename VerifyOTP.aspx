<%@ Page Title="EcoWaste - Verify OTP" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="VerifyOTP.aspx.cs" Inherits="E_Waste.VerifyOTP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
       
        .modal-overlay {
            max-width: 500px;
            margin: 60px auto;
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: 1px solid #e5e7eb;
            text-align: center;
        }

        .otp-icon {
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

        .modal-overlay h2 {
            font-size: 24px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 8px;
        }

        .modal-overlay p {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 24px;
        }

        .email-highlight {
            font-weight: 700;
            color: #111827;
        }

        .otp-inputs {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-bottom: 24px;
        }

        .otp-box {
            width: 48px;
            height: 54px;
            font-size: 22px;
            font-weight: 800;
            text-align: center;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            outline: none;
            color: #111827;
        }

        .otp-box:focus {
            border-color: #1b6938;
        }

        .resend-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 24px;
        }

        .resend-link {
            color: #1b6938;
            font-weight: 700;
            text-decoration: none;
        }

        .btn-verify {
            width: 100%;
            padding: 14px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-bottom: 16px;
            transition: background 0.2s;
        }

        .btn-verify:hover {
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
    <div class="modal-overlay">
        <div class="otp-icon">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path><polyline points="9 12 11 14 15 10"></polyline></svg>
        </div>
        <h2>Verify OTP Code</h2>
        <p>Enter your registered email address to receive and verify your 6-digit OTP code.</p>

        <!-- Email Address Input Box with ASP.NET Validation -->
        <div style="text-align:left; margin-bottom:20px;">
            <label style="display:block; font-size:13px; font-weight:600; color:#374151; margin-bottom:6px;">Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="e.g. dhyey.patel@gmail.com" Style="width:100%; padding:11px 14px; border:1px solid #d1d5db; border-radius:8px; font-size:14px; outline:none;"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                ErrorMessage="Email address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgOtp"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email address." 
                CssClass="val-error" Display="Dynamic" ValidationGroup="vgOtp"></asp:RegularExpressionValidator>
        </div>

        <div class="otp-inputs">
            <asp:TextBox ID="txtOtp1" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, 'txtOtp2', '')" autocomplete="off"></asp:TextBox>
            <asp:TextBox ID="txtOtp2" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, 'txtOtp3', 'txtOtp1')" autocomplete="off"></asp:TextBox>
            <asp:TextBox ID="txtOtp3" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, 'txtOtp4', 'txtOtp2')" autocomplete="off"></asp:TextBox>
            <asp:TextBox ID="txtOtp4" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, 'txtOtp5', 'txtOtp3')" autocomplete="off"></asp:TextBox>
            <asp:TextBox ID="txtOtp5" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, 'txtOtp6', 'txtOtp4')" autocomplete="off"></asp:TextBox>
            <asp:TextBox ID="txtOtp6" runat="server" CssClass="otp-box" MaxLength="1" ClientIDMode="Static" onkeyup="moveNext(this, '', 'txtOtp5')" autocomplete="off"></asp:TextBox>
        </div>
        <asp:RequiredFieldValidator ID="rfvOtp1" runat="server" ControlToValidate="txtOtp1" ErrorMessage="Please enter the complete 6-digit OTP code." CssClass="val-error" Display="Dynamic" ValidationGroup="vgOtp"></asp:RequiredFieldValidator>

        <script type="text/javascript">
            function moveNext(current, nextFieldID, prevFieldID) {
                var key = event.key || event.keyCode;
                if (key === "Backspace" || key === 8) {
                    if (prevFieldID && prevFieldID !== '') {
                        var prev = document.getElementById(prevFieldID);
                        if (prev) prev.focus();
                    }
                } else if (current.value.length >= 1) {
                    if (nextFieldID && nextFieldID !== '') {
                        var next = document.getElementById(nextFieldID);
                        if (next) next.focus();
                    }
                }
            }
        </script>

        <div class="resend-row">
            <span>Didn't receive code?</span>
            <a href="#" class="resend-link">Resend OTP (0:45)</a>
        </div>

        <asp:Button ID="btnVerify" runat="server" Text="VERIFY & PROCEED" CssClass="btn-verify" ValidationGroup="vgOtp" OnClick="btnVerify_Click" />

        <div>
            <a href="Login.aspx" class="back-login">← Back to Login</a>
        </div>
    </div>
</asp:Content>
