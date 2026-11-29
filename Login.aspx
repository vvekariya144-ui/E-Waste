<%@ Page Title="EcoWaste - Login" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="E_Waste.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
       
        .login-layout {
            max-width: 1000px;
            margin: 50px auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: #ffffff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border: 1px solid #e5e7eb;
        }

        .login-left {
            background: #eef7f0;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .login-bin-graphic {
            margin-bottom: 24px;
        }

        .login-left h2 {
            font-size: 24px;
            font-weight: 800;
            color: #1b6938;
            margin-bottom: 8px;
        }

        .login-left p {
            color: #6b7280;
            font-size: 14px;
        }

        .login-right {
            padding: 60px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-right h2 {
            font-size: 28px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 6px;
        }

        .login-subtitle {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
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
            transition: border 0.2s;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .input-icon-right {
            position: absolute;
            right: 14px;
            top: 36px;
            color: #9ca3af;
            cursor: pointer;
        }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            font-size: 13px;
            color: #4b5563;
        }

        .forgot-link {
            color: #1b6938;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-login-submit {
            width: 100%;
            padding: 14px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-login-submit:hover {
            background: #14532d;
        }

        .register-footer {
            text-align: center;
            margin-top: 24px;
            font-size: 14px;
            color: #6b7280;
        }

        .register-footer a {
            color: #1b6938;
            font-weight: 700;
            text-decoration: none;
        }

        /* BLURRED BACKDROP MODAL OVERLAY MATCHING FIGMA PDF PAGE 5 */
        .modal-backdrop-blur {
            position: fixed;
            top: 0;
            left: 0;
            width: 100vw;
            height: 100vh;
            background: rgba(15, 23, 42, 0.55);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 3000;
        }

        .modal-forgot-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 36px 40px;
            width: 90%;
            max-width: 480px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            border: 1px solid #e5e7eb;
            position: relative;
            text-align: center;
            animation: fadeInModal 0.25s ease-out;
        }

        @keyframes fadeInModal {
            from { opacity: 0; transform: scale(0.95) translateY(-10px); }
            to { opacity: 1; transform: scale(1) translateY(0); }
        }

        .modal-close-btn {
            position: absolute;
            top: 18px;
            right: 20px;
            background: #f3f4f6;
            border: none;
            width: 32px;
            height: 32px;
            border-radius: 50%;
            font-size: 16px;
            font-weight: 700;
            color: #4b5563;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal-close-btn:hover {
            background: #e5e7eb;
            color: #111827;
        }

        .modal-icon-circle {
            width: 56px;
            height: 56px;
            background: #e8f5e9;
            color: #1b6938;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
        }

        .otp-inputs-modal {
            display: flex;
            gap: 8px;
            justify-content: center;
            margin-bottom: 20px;
        }

        .otp-box-modal {
            width: 44px;
            height: 50px;
            font-size: 20px;
            font-weight: 800;
            text-align: center;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            outline: none;
            color: #111827;
        }

        .otp-box-modal:focus {
            border-color: #1b6938;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-layout">
        <!-- Left Side Graphic -->
        <div class="login-left">
            <div class="login-bin-graphic">
                <svg width="150" height="180" viewBox="0 0 180 210" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <rect x="35" y="25" width="55" height="42" rx="4" fill="#2d3748" transform="rotate(-12 35 25)"/>
                    <rect x="40" y="30" width="45" height="32" rx="2" fill="#64748b" transform="rotate(-12 35 25)"/>
                    <rect x="98" y="20" width="28" height="50" rx="5" fill="#1e293b" transform="rotate(10 98 20)"/>
                    <rect x="101" y="25" width="22" height="38" rx="2" fill="#38bdf8" transform="rotate(10 98 20)"/>
                    <rect x="70" y="15" width="30" height="45" rx="3" fill="#0f766e" transform="rotate(-2 70 15)"/>
                    <rect x="25" y="70" width="130" height="14" rx="4" fill="#14532d"/>
                    <path d="M35 84 L145 84 L133 190 C131 198 123 204 114 204 L66 204 C57 204 49 198 47 190 Z" fill="#1b6938"/>
                    <path d="M90 115 L82 132 H90 L85 146 L102 126 H94 L98 115 Z" fill="#ffffff"/>
                    <path d="M82 122 C78 126 76 134 80 140" stroke="#ffffff" stroke-width="3" stroke-linecap="round"/>
                    <path d="M98 146 C102 142 104 134 100 128" stroke="#ffffff" stroke-width="3" stroke-linecap="round"/>
                </svg>
            </div>
            <h2>Recycle Smart, Save Earth</h2>
            <p>Dispose of your electronic items in an eco-friendly way.</p>
        </div>

        <!-- Right Side Login Form -->
        <div class="login-right">
            <h2>Welcome Back!</h2>
            <div class="login-subtitle">Login to continue managing your e-waste pickups</div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Font-Size="13px" Visible="false"></asp:Label>

            <!-- Email Address -->
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="abc@gmail.com"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                    ErrorMessage="Email address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgLogin"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ErrorMessage="Please enter a valid email address (e.g. abc@gmail.com)." 
                    CssClass="val-error" Display="Dynamic" ValidationGroup="vgLogin"></asp:RegularExpressionValidator>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••••••"></asp:TextBox>
                <div class="input-icon-right">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgLogin"></asp:RequiredFieldValidator>
            </div>

            <!-- Options -->
            <div class="form-options">
                <label><asp:CheckBox ID="chkRemember" runat="server" /> Remember me</label>
                <asp:LinkButton ID="btnOpenForgotModal" runat="server" CssClass="forgot-link" OnClick="btnOpenForgotModal_Click" CausesValidation="false">Forgot Password?</asp:LinkButton>
            </div>

            <!-- Login Button -->
            <asp:Button ID="btnLogin" runat="server" Text="LOGIN" CssClass="btn-login-submit" 
                ValidationGroup="vgLogin" OnClick="btnLogin_Click" />

            <div class="register-footer">
                Don't have an account? <a href="Register.aspx">Register</a>
            </div>
        </div>
    </div>

    <!-- FORGOT PASSWORD / VERIFY OTP / RESET PASSWORD POPUP MODAL (BLUR BACKDROP) -->
    <asp:Panel ID="pnlForgotModal" runat="server" Visible="false" CssClass="modal-backdrop-blur">
        <div class="modal-forgot-card">
            <asp:Button ID="btnCloseModal" runat="server" Text="✕" CssClass="modal-close-btn" OnClick="btnCloseModal_Click" CausesValidation="false" />

            <!-- STEP 1: ENTER EMAIL & SEND OTP -->
            <asp:Panel ID="pnlStep1_SendOtp" runat="server" Visible="true">
                <div class="modal-icon-circle">
                    <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="4" width="20" height="16" rx="2"></rect><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"></path></svg>
                </div>
                <h2 style="font-size:22px; font-weight:800; color:#111827; margin-bottom:6px;">Forgot Password?</h2>
                <p style="font-size:13px; color:#6b7280; margin-bottom:22px;">Enter your registered email address below. We will send a 6-digit OTP code to reset your password.</p>

                <div class="form-group" style="text-align:left; margin-bottom:20px;">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtForgotEmail" runat="server" CssClass="form-control" placeholder="abc@gmail.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvForgotEmail" runat="server" ControlToValidate="txtForgotEmail" 
                        ErrorMessage="Email address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgSendOtp"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revForgotEmail" runat="server" ControlToValidate="txtForgotEmail" 
                        ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ErrorMessage="Enter a valid email address (e.g. abc@gmail.com)." 
                        CssClass="val-error" Display="Dynamic" ValidationGroup="vgSendOtp"></asp:RegularExpressionValidator>
                </div>

                <asp:Button ID="btnSendOtp" runat="server" Text="SEND OTP" CssClass="btn-login-submit" ValidationGroup="vgSendOtp" OnClick="btnSendOtp_Click" />
            </asp:Panel>

            <!-- STEP 2: VERIFY OTP CODE -->
            <asp:Panel ID="pnlStep2_VerifyOtp" runat="server" Visible="false">
                <div class="modal-icon-circle">
                    <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path><polyline points="9 12 11 14 15 10"></polyline></svg>
                </div>
                <h2 style="font-size:22px; font-weight:800; color:#111827; margin-bottom:6px;">Verify OTP Code</h2>
                <p style="font-size:13px; color:#6b7280; margin-bottom:20px;">We've sent a 6-digit verification code to your email:<br /><strong style="color:#111827;"><asp:Label ID="lblSentEmail" runat="server"></asp:Label></strong></p>

                <div class="otp-inputs-modal">
                    <asp:TextBox ID="txtModalOtp1" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, 'txtModalOtp2', '')" autocomplete="off"></asp:TextBox>
                    <asp:TextBox ID="txtModalOtp2" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, 'txtModalOtp3', 'txtModalOtp1')" autocomplete="off"></asp:TextBox>
                    <asp:TextBox ID="txtModalOtp3" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, 'txtModalOtp4', 'txtModalOtp2')" autocomplete="off"></asp:TextBox>
                    <asp:TextBox ID="txtModalOtp4" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, 'txtModalOtp5', 'txtModalOtp3')" autocomplete="off"></asp:TextBox>
                    <asp:TextBox ID="txtModalOtp5" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, 'txtModalOtp6', 'txtModalOtp4')" autocomplete="off"></asp:TextBox>
                    <asp:TextBox ID="txtModalOtp6" runat="server" CssClass="otp-box-modal" MaxLength="1" ClientIDMode="Static" onkeyup="moveNextModal(this, '', 'txtModalOtp5')" autocomplete="off"></asp:TextBox>
                </div>

                <asp:RequiredFieldValidator ID="rfvModalOtp1" runat="server" ControlToValidate="txtModalOtp1" ErrorMessage="Please enter the complete 6-digit OTP code." CssClass="val-error" Display="Dynamic" ValidationGroup="vgVerifyOtp"></asp:RequiredFieldValidator>

                <script type="text/javascript">
                    function moveNextModal(current, nextID, prevID) {
                        var key = event.key || event.keyCode;
                        if (key === "Backspace" || key === 8) {
                            if (prevID) {
                                var prev = document.getElementById(prevID);
                                if (prev) prev.focus();
                            }
                        } else if (current.value.length >= 1) {
                            if (nextID) {
                                var next = document.getElementById(nextID);
                                if (next) next.focus();
                            }
                        }
                    }
                </script>

                <div style="display:flex; justify-content:space-between; font-size:12px; color:#6b7280; margin:16px 0 20px;">
                    <span>Didn't receive code?</span>
                    <a href="#" style="color:#1b6938; font-weight:700; text-decoration:none;">Resend OTP (0:45)</a>
                </div>

                <asp:Button ID="btnVerifyOtp" runat="server" Text="VERIFY OTP" CssClass="btn-login-submit" ValidationGroup="vgVerifyOtp" OnClick="btnVerifyOtp_Click" />
            </asp:Panel>

            <!-- STEP 3: RESET NEW PASSWORD -->
            <asp:Panel ID="pnlStep3_ResetPassword" runat="server" Visible="false">
                <div class="modal-icon-circle">
                    <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect><path d="M7 11V7a5 5 0 0 1 10 0v4"></path></svg>
                </div>
                <h2 style="font-size:22px; font-weight:800; color:#111827; margin-bottom:6px;">Reset Your Password</h2>
                <p style="font-size:13px; color:#6b7280; margin-bottom:20px;">Your OTP has been verified! Enter your new password below.</p>

                <div class="form-group" style="text-align:left; margin-bottom:16px;">
                    <label class="form-label">New Password</label>
                    <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNewPass" runat="server" ControlToValidate="txtNewPass" ErrorMessage="New password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgResetPass"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group" style="text-align:left; margin-bottom:20px;">
                    <label class="form-label">Confirm New Password</label>
                    <asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter new password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirmPass" runat="server" ControlToValidate="txtConfirmPass" ErrorMessage="Confirm password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgResetPass"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvPassMatch" runat="server" ControlToValidate="txtConfirmPass" ControlToCompare="txtNewPass" ErrorMessage="Passwords do not match." CssClass="val-error" Display="Dynamic" ValidationGroup="vgResetPass"></asp:CompareValidator>
                </div>

                <asp:Button ID="btnSavePassword" runat="server" Text="SAVE NEW PASSWORD" CssClass="btn-login-submit" ValidationGroup="vgResetPass" OnClick="btnSavePassword_Click" />
            </asp:Panel>

            <!-- STEP 4: SUCCESS NOTIFICATION -->
            <asp:Panel ID="pnlStep4_Success" runat="server" Visible="false">
                <div class="modal-icon-circle" style="background:#dcfce7; color:#15803d;">
                    <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                </div>
                <h2 style="font-size:22px; font-weight:800; color:#111827; margin-bottom:6px;">Password Updated!</h2>
                <p style="font-size:13px; color:#6b7280; margin-bottom:22px;">Your password has been reset successfully. You can now login with your new password.</p>

                <asp:Button ID="btnBackToLoginModal" runat="server" Text="BACK TO LOGIN" CssClass="btn-login-submit" OnClick="btnCloseModal_Click" CausesValidation="false" />
            </asp:Panel>

        </div>
    </asp:Panel>
</asp:Content>
