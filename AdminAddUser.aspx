<%@ Page Title="EcoWaste - Add New User Account" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminAddUser.aspx.cs" Inherits="E_Waste.AdminAddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* ADD USER MODAL STYLES */
        .modal-card {
            max-width: 520px;
            margin: 50px auto;
            background: #ffffff;
            border-radius: 20px;
            padding: 36px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            border: 1px solid #e5e7eb;
        }

        .modal-top {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 24px;
        }

        .user-icon-circle {
            width: 44px;
            height: 44px;
            background: #eef7f0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: #1b6938;
        }

        .user-icon-circle svg {
            stroke: #1b6938;
        }

        .modal-top h2 {
            font-size: 20px;
            font-weight: 800;
            color: #111827;
        }

        .modal-top p {
            font-size: 13px;
            color: #6b7280;
        }

        .form-group {
            margin-bottom: 18px;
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
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .btn-cancel {
            flex: 1;
            padding: 12px;
            background: #f3f4f6;
            color: #374151;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            transition: background 0.2s;
        }

        .btn-cancel:hover {
            background: #e5e7eb;
        }

        .btn-create-user {
            flex: 1.5;
            padding: 12px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-create-user:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="modal-card">
        <div class="modal-top">
            <div class="user-icon-circle"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg></div>
            <div>
                <h2>Add New User Account</h2>
                <p>Create a new platform user, recycler partner, or admin administrator.</p>
            </div>
        </div>

        <!-- Full Name -->
        <div class="form-group">
            <label class="form-label">Full Name</label>
            <asp:TextBox ID="txtAddName" runat="server" CssClass="form-control" placeholder="e.g. Ramesh Shah"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddName" runat="server" ControlToValidate="txtAddName" 
                ErrorMessage="Full Name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
        </div>

        <!-- Email Address -->
        <div class="form-group">
            <label class="form-label">Email Address</label>
            <asp:TextBox ID="txtAddEmail" runat="server" CssClass="form-control" placeholder="abc@gmail.com"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddEmail" runat="server" ControlToValidate="txtAddEmail" 
                ErrorMessage="Email Address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revAddEmail" runat="server" ControlToValidate="txtAddEmail"
                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ErrorMessage="Please enter a valid email address (e.g. abc@gmail.com)." 
                CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RegularExpressionValidator>
        </div>

        <!-- Phone Number -->
        <div class="form-group">
            <label class="form-label">Phone Number</label>
            <asp:TextBox ID="txtAddPhone" runat="server" CssClass="form-control" MaxLength="10" placeholder="10-digit mobile number" onkeypress="return isNumberKey(event);"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddPhone" runat="server" ControlToValidate="txtAddPhone" 
                ErrorMessage="Phone Number is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revAddPhone" runat="server" ControlToValidate="txtAddPhone"
                ValidationExpression="^\d{10}$" ErrorMessage="Please enter a valid 10-digit mobile number." 
                CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RegularExpressionValidator>
        </div>

     <!-- Gender -->
        <div class="form-group">
            <label class="form-label">Gender</label>
            <asp:RadioButtonList ID="rblAddGender" runat="server" RepeatDirection="Horizontal" CellPadding="10" style="font-size:14px; color:#374151;">
                <asp:ListItem Value="Male">Male</asp:ListItem>
                <asp:ListItem Value="Female">Female</asp:ListItem>
            </asp:RadioButtonList>
            <asp:RequiredFieldValidator ID="rfvAddGender" runat="server" ControlToValidate="rblAddGender" 
                ErrorMessage="Please select gender." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
        </div>

        <!-- Address -->
        <div class="form-group">
            <label class="form-label">Address</label>
            <asp:TextBox ID="txtAddAddress" runat="server" CssClass="form-control" placeholder="Enter house/street address"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddAddress" runat="server" ControlToValidate="txtAddAddress" 
                ErrorMessage="Address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
        </div>

        <!-- State -->
        <div class="form-group">
            <label class="form-label">State</label>
            <asp:DropDownList ID="ddlAddState" runat="server" CssClass="form-control">
                <asp:ListItem Value="Gujarat" Selected="True">Gujarat</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvAddState" runat="server" ControlToValidate="ddlAddState" InitialValue=""
                ErrorMessage="State is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
        </div>

 <!-- City & Pincode -->
        <div style="display:grid; grid-template-columns:1fr 1fr; gap:12px;">
            <div class="form-group">
                <label class="form-label">City</label>
                <asp:DropDownList ID="ddlAddCity" runat="server" CssClass="form-control">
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
                <asp:RequiredFieldValidator ID="rfvAddCity" runat="server" ControlToValidate="ddlAddCity" InitialValue=""
                    ErrorMessage="Please select city." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Pincode</label>
                <asp:TextBox ID="txtAddPincode" runat="server" CssClass="form-control" MaxLength="6" placeholder="6-digit pincode" onkeypress="return isNumberKey(event);"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddPincode" runat="server" ControlToValidate="txtAddPincode" 
                    ErrorMessage="Pincode is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revAddPincode" runat="server" ControlToValidate="txtAddPincode"
                    ValidationExpression="^\d{6}$" ErrorMessage="Please enter a valid 6-digit pincode." 
                    CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RegularExpressionValidator>
            </div>
        </div>

        <!-- Account Role -->
        <div class="form-group">
            <label class="form-label">Account Role</label>
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                 <asp:ListItem Value="User">User (Standard Residential Account)</asp:ListItem>
                <asp:ListItem Value="Recycler">Recycler Partner (Processing Facility)</asp:ListItem>
                <asp:ListItem Value="Admin">System Admin (Superuser Privileges)</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Initial Password -->
        <div class="form-group">
            <label class="form-label">Set Initial Password</label>
            <asp:TextBox ID="txtAddPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••••••"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvAddPwd" runat="server" ControlToValidate="txtAddPassword" 
                ErrorMessage="Initial Password is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddUser"></asp:RequiredFieldValidator>
        </div>

        <!-- Buttons -->
        <div class="btn-group">
            <a href="AdminManageUsers.aspx" class="btn-cancel">CANCEL</a>
            <asp:Button ID="btnSubmitUser" runat="server" Text="+ CREATE USER ACCOUNT" CssClass="btn-create-user" 
                ValidationGroup="vgAddUser" OnClick="btnSubmitUser_Click" />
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
