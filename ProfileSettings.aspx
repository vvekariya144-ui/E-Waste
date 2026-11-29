<%@ Page Title="EcoWaste - Account Settings" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="ProfileSettings.aspx.cs" Inherits="E_Waste.ProfileSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        
        .portal-wrapper {
            background-color: #f8faf8;
            flex: 1;
            display: flex;
            padding: 30px 40px;
        }

        .portal-layout {
            max-width: 1300px;
            width: 100%;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 30px;
            align-items: stretch;
        }

        .sidebar {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px 16px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            border: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            height: 100%;
        }

        .sidebar-menu {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 10px;
            text-decoration: none;
            color: #4b5563;
            font-size: 14px;
            font-weight: 500;
        }

        .sidebar-link:hover, .sidebar-link.active {
            background: #e8f5e9;
            color: #1b6938;
            font-weight: 700;
        }

        .sidebar-link.active svg {
            stroke: #1b6938;
        }

        .sidebar-logout {
            color: #dc2626;
            font-weight: 600;
        }

        .portal-content {
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .page-header h2 {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
        }

        .page-header p {
            color: #6b7280;
            font-size: 14px;
        }

        .profile-banner {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .user-meta {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .avatar-lg {
            width: 60px;
            height: 60px;
            background: #e8f5e9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
        }

        .user-meta h4 {
            font-size: 18px;
            font-weight: 800;
            color: #111827;
        }

        .user-meta p {
            font-size: 13px;
            color: #6b7280;
        }

        .btn-photo {
            padding: 8px 16px;
            background: #f3f4f6;
            color: #374151;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }

        .card-box {
            background: #ffffff;
            border-radius: 16px;
            padding: 28px;
            border: 1px solid #e5e7eb;
        }

        .card-title {
            font-size: 18px;
            font-weight: 800;
            margin-bottom: 20px;
            color: #111827;
        }

        .form-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-grid-3 {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 16px;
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

        .pwd-rules {
            background: #eef7f0;
            padding: 14px 20px;
            border-radius: 8px;
            font-size: 12px;
            color: #1b6938;
            margin-bottom: 20px;
            border: 1px solid #c8e6c9;
        }

        .btn-save-dark {
            padding: 12px 28px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-save-dark:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <!-- Sidebar -->
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="UserDashboard.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        Dashboard
                    </a>
                    <a href="AddEWaste.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="16"></line><line x1="8" y1="12" x2="16" y2="12"></line></svg>
                        Add E-Waste
                    </a>
                    <a href="MyRequests.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                        My Requests
                    </a>
                    <a href="RecyclingHistory.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.4-5.7L20 9"></path><polyline points="15 9 20 9 20 4"></polyline></svg>
                        Recycling History
                    </a>
                    <a href="ProfileSettings.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                        Profile Settings
                    </a>
                    <a href="HelpSupport.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"></path><line x1="12" y1="17" x2="12.01" y2="17"></line></svg>
                        Help & Support
                    </a>
                </div>
                <a href="Login.aspx" class="sidebar-link sidebar-logout">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#dc2626" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
                    Logout
                </a>
            </aside>

            <!-- Main Content -->
            <main class="portal-content">
                <div class="page-header">
                    <h2>Account Settings</h2>
                    <p>Manage your profile details, pickup addresses, and password security in one place.</p>
                </div>

                <div class="profile-banner">
                    <div class="user-meta">
                        <div class="avatar-lg"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg></div>
                        <div>
                            <h4><asp:Label ID="lblProfileHeaderName" runat="server" Text="User"></asp:Label></h4>
                            <p><asp:Label ID="lblProfileHeaderSub" runat="server" Text=""></asp:Label></p>
                        </div>
                    </div>
                    <button type="button" class="btn-photo">Change Photo</button>
                </div>

                <div class="card-box">
                    <h3 class="card-title">Personal Details</h3>
                    <div class="form-grid-2">
                        <div class="form-group">
                            <label class="form-label">Full Name</label>
                            <asp:TextBox ID="txtProfileName" runat="server" CssClass="form-control" Text="Dhyey Patel"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvProfileName" runat="server" ControlToValidate="txtProfileName" 
                                ErrorMessage="Full Name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Email Address</label>
                            <asp:TextBox ID="txtProfileEmail" runat="server" CssClass="form-control" Text="dhyey.patel@gmail.com"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvProfileEmail" runat="server" ControlToValidate="txtProfileEmail" 
                                ErrorMessage="Email is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Phone Number</label>
                            <asp:TextBox ID="txtProfilePhone" runat="server" CssClass="form-control" MaxLength="10" placeholder="10-digit mobile number"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvProfilePhone" runat="server" ControlToValidate="txtProfilePhone" 
                                ErrorMessage="Phone number is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revProfilePhone" runat="server" ControlToValidate="txtProfilePhone"
                                ValidationExpression="^\d{10}$" ErrorMessage="Please enter a valid 10-digit mobile number." 
                                CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RegularExpressionValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Default Pickup Address</label>
                            <asp:TextBox ID="txtProfileAddress" runat="server" CssClass="form-control" placeholder="House / Street Address"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvProfileAddress" runat="server" ControlToValidate="txtProfileAddress" 
                                ErrorMessage="Address is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">State</label>
                            <asp:DropDownList ID="ddlProfileState" runat="server" CssClass="form-control">
                                <asp:ListItem Value="Gujarat" Selected="True">Gujarat</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvProfileState" runat="server" ControlToValidate="ddlProfileState" InitialValue=""
                                ErrorMessage="State is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">City</label>
                            <asp:DropDownList ID="ddlProfileCity" runat="server" CssClass="form-control">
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
                            <asp:RequiredFieldValidator ID="rfvProfileCity" runat="server" ControlToValidate="ddlProfileCity" InitialValue=""
                                ErrorMessage="Please select your city." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Pincode</label>
                            <asp:TextBox ID="txtProfilePincode" runat="server" CssClass="form-control" MaxLength="6" placeholder="6-digit pincode"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvProfilePincode" runat="server" ControlToValidate="txtProfilePincode" 
                                ErrorMessage="Pincode is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="revProfilePincode" runat="server" ControlToValidate="txtProfilePincode"
                                ValidationExpression="^\d{6}$" ErrorMessage="Please enter a valid 6-digit pincode." 
                                CssClass="val-error" Display="Dynamic" ValidationGroup="vgPersonal"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                    <asp:Button ID="btnSavePersonal" runat="server" Text="SAVE CHANGES" CssClass="btn-save-dark" ValidationGroup="vgPersonal" OnClick="btnSavePersonal_Click" />
                </div>

                <div class="card-box">
                    <h3 class="card-title">Security & Password</h3>
                    <div class="form-grid-3">
                        <div class="form-group">
                            <label class="form-label">Current Password</label>
                            <asp:TextBox ID="txtCurrPwd" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••••••"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">New Password</label>
                            <asp:TextBox ID="txtNewPwd" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Confirm New Password</label>
                            <asp:TextBox ID="txtConfPwd" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter new password"></asp:TextBox>
                            <asp:CompareValidator ID="cvProfilePwd" runat="server" ControlToValidate="txtConfPwd" ControlToCompare="txtNewPwd" 
                                ErrorMessage="Passwords do not match." CssClass="val-error" Display="Dynamic" ValidationGroup="vgSecurity"></asp:CompareValidator>
                        </div>
                    </div>

                    <div class="pwd-rules">
                        <strong>Password Requirements:</strong><br />
                        • At least 8 characters in length • Include at least 1 number and 1 special symbol (!@#$%^&*)
                    </div>

                    <asp:Button ID="btnUpdatePassword" runat="server" Text="UPDATE PASSWORD" CssClass="btn-save-dark" ValidationGroup="vgSecurity" OnClick="btnUpdatePassword_Click" />
                </div>
            </main>
        </div>
    </div>
</asp:Content>
