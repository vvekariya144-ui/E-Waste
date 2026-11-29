<%@ Page Title="EcoWaste - Register" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="E_Waste.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
     
        .register-layout {
            max-width: 1000px;
            margin: 40px auto;
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            background: #ffffff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            border: 1px solid #e5e7eb;
        }

        .register-left {
            background: #eef7f0;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        .register-bin-graphic {
            margin-bottom: 24px;
        }

        .register-left h2 {
            font-size: 24px;
            font-weight: 800;
            color: #1b6938;
            margin-bottom: 8px;
        }

        .register-left p {
            color: #6b7280;
            font-size: 14px;
        }

        .register-right {
            padding: 50px 40px;
        }

        .register-right h2 {
            font-size: 28px;
            font-weight: 800;
            color: #111827;
            margin-bottom: 6px;
        }

        .register-subtitle {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 16px;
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
            padding: 11px 14px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .input-icon-right {
            position: absolute;
            right: 14px;
            top: 34px;
            color: #9ca3af;
            cursor: pointer;
        }

        .btn-register-submit {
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
            transition: background 0.2s;
        }

        .btn-register-submit:hover {
            background: #14532d;
        }

        .login-footer {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #6b7280;
        }

        .login-footer a {
            color: #1b6938;
            font-weight: 700;
            text-decoration: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-layout">
        <div class="register-left">
            <div class="register-bin-graphic">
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
            <h2>Join Our Green Initiative</h2>
            <p>Create an account and make a sustainable future today.</p>
        </div>

        <div class="register-right">
            <h2>Create Account</h2>
            <div class="register-subtitle">Fill in your details to get started with EcoWaste</div>

            <!-- Full Name -->
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" 
                    ErrorMessage="Full Name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
            </div>

            <!-- Email Address -->
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtRegEmail" runat="server" CssClass="form-control" placeholder="Enter your email address"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvRegEmail" runat="server" ControlToValidate="txtRegEmail" 
                    ErrorMessage="Email Address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revRegEmail" runat="server" ControlToValidate="txtRegEmail"
                    ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" ErrorMessage="Invalid email address format." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RegularExpressionValidator>
            </div>

            <!-- Phone Number -->
            <div class="form-group">
                <label class="form-label">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="10" placeholder="10-digit mobile number" onkeypress="return isNumberKey(event);"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" 
                    ErrorMessage="Phone Number is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                    ValidationExpression="^\d{10}$" ErrorMessage="Please enter a valid 10-digit mobile number." 
                    CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RegularExpressionValidator>
            </div>

            <!-- Gender -->
            <div class="form-group">
                <label class="form-label">Gender</label>
                <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal" CellPadding="10" style="font-size:14px; color:#374151;">
                    <asp:ListItem Value="Male">Male</asp:ListItem>
                    <asp:ListItem Value="Female">Female</asp:ListItem>
                </asp:RadioButtonList>
                <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="rblGender" 
                    ErrorMessage="Please select your gender." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
            </div>

            <!-- Address -->
            <div class="form-group">
                <label class="form-label">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Enter your house/street address"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" 
                    ErrorMessage="Address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
            </div>

            <!-- State, City & Pincode -->
            <div class="form-group">
                <label class="form-label">State</label>
                <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control">
                    <asp:ListItem Value="Gujarat" Selected="True">Gujarat</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="ddlState" InitialValue=""
                    ErrorMessage="State is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
            </div>

            <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
                <div class="form-group">
                    <label class="form-label">City</label>
                    <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-control">
                        <asp:ListItem Value="">-- Select City --</asp:ListItem>
                        <asp:ListItem Value="Ahmedabad">Ahmedabad</asp:ListItem>
                        <asp:ListItem Value="Amreli">Amreli</asp:ListItem>
                        <asp:ListItem Value="Anand">Anand</asp:ListItem>
                        <asp:ListItem Value="Bharuch">Bharuch</asp:ListItem>
                        <asp:ListItem Value="Bhavnagar">Bhavnagar</asp:ListItem>
                        <asp:ListItem Value="Bhuj">Bhuj</asp:ListItem>
                        <asp:ListItem Value="Botad">Botad</asp:ListItem>
                        <asp:ListItem Value="Dahod">Dahod</asp:ListItem>
                        <asp:ListItem Value="Gandhinagar">Gandhinagar</asp:ListItem>
                        <asp:ListItem Value="Jamnagar">Jamnagar</asp:ListItem>
                        <asp:ListItem Value="Junagadh">Junagadh</asp:ListItem>
                        <asp:ListItem Value="Mehsana">Mehsana</asp:ListItem>
                        <asp:ListItem Value="Morbi">Morbi</asp:ListItem>
                        <asp:ListItem Value="Nadiad">Nadiad</asp:ListItem>
                        <asp:ListItem Value="Navsari">Navsari</asp:ListItem>
                        <asp:ListItem Value="Palanpur">Palanpur</asp:ListItem>
                        <asp:ListItem Value="Porbandar">Porbandar</asp:ListItem>
                        <asp:ListItem Value="Rajkot">Rajkot</asp:ListItem>
                        <asp:ListItem Value="Surat">Surat</asp:ListItem>
                        <asp:ListItem Value="Surendranagar">Surendranagar</asp:ListItem>
                        <asp:ListItem Value="Vadodara">Vadodara</asp:ListItem>
                        <asp:ListItem Value="Valsad">Valsad</asp:ListItem>
                        <asp:ListItem Value="Vapi">Vapi</asp:ListItem>
                        <asp:ListItem Value="Veraval">Veraval</asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="ddlCity" InitialValue=""
                        ErrorMessage="Please select your city." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label class="form-label">Pincode</label>
                    <asp:TextBox ID="txtPincode" runat="server" CssClass="form-control" MaxLength="6" placeholder="6-digit pincode" onkeypress="return isNumberKey(event);"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPincode" runat="server" ControlToValidate="txtPincode" 
                        ErrorMessage="Pincode is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revPincode" runat="server" ControlToValidate="txtPincode"
                        ValidationExpression="^\d{6}$" ErrorMessage="Please enter a valid 6-digit pincode." 
                        CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RegularExpressionValidator>
                </div>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label class="form-label">Password</label>
                <asp:TextBox ID="txtRegPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Create a password"></asp:TextBox>
                <div class="input-icon-right">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                </div>
                <asp:RequiredFieldValidator ID="rfvRegPassword" runat="server" ControlToValidate="txtRegPassword" 
                    ErrorMessage="Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <asp:TextBox ID="txtRegConfirm" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter your password"></asp:TextBox>
                <div class="input-icon-right">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                </div>
                <asp:RequiredFieldValidator ID="rfvRegConfirm" runat="server" ControlToValidate="txtRegConfirm" 
                    ErrorMessage="Confirm Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvRegPassword" runat="server" ControlToValidate="txtRegConfirm" ControlToCompare="txtRegPassword" 
                    ErrorMessage="Passwords do not match." CssClass="val-error" Display="Dynamic" ValidationGroup="vgRegister"></asp:CompareValidator>
            </div>

            <div class="form-group" style="font-size:13px; color:#374151;">
                <label><asp:CheckBox ID="chkTerms" runat="server" Checked="true" /> I agree to the <a href="#" style="color:#1b6938; font-weight:600;">Terms & Conditions</a></label>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="REGISTER" CssClass="btn-register-submit" 
                ValidationGroup="vgRegister" OnClick="btnRegister_Click" />

            <div class="login-footer">
                Already have an account? <a href="Login.aspx">Login</a>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57))
                return false;
            return true;
        }
    </script>
</asp:Content>
