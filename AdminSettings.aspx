<%@ Page Title="EcoWaste - System Settings" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminSettings.aspx.cs" Inherits="E_Waste.AdminSettings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .portal-wrapper {
            background-color: #f8faf8;
            flex: 1;
            display: flex;
            padding: 30px 40px;
        }

        .portal-layout {
            max-width: 1350px;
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
            background: #eef7f0;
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

        .admin-banner {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .admin-meta {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .avatar-admin-lg {
            width: 60px;
            height: 60px;
            background: #1b6938;
            color: #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: 700;
        }

        .admin-meta h4 {
            font-size: 18px;
            font-weight: 800;
        }

        .admin-meta p {
            font-size: 13px;
            color: #6b7280;
        }

        .btn-cred {
            padding: 8px 16px;
            background: #eef7f0;
            color: #1b6938;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-cred:hover {
            background: #dcfce7;
        }

        .card-box {
            background: #ffffff;
            border-radius: 16px;
            padding: 28px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
        }

        .card-title {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
            color: #111827;
        }

        .form-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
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
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .btn-save-green {
            padding: 12px 28px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            margin-top: 10px;
            transition: background 0.2s;
        }

        .btn-save-green:hover {
            background: #14532d;
        }

        .sec-notice {
            background: #eef7f0;
            color: #1b6938;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            font-weight: 500;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="AdminDashboard.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        Dashboard
                    </a>
                    <a href="AdminManageUsers.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                        Manage Users
                    </a>
                    <a href="AdminPickupRequests.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="16.5" y1="9.4" x2="7.5" y2="4.21"></line><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path><polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline><line x1="12" y1="22.08" x2="12" y2="12"></line></svg>
                        Pickup Requests
                    </a>
                    <a href="AdminCategoryRates.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20.59 13.41l-7.17 7.17a2 2 0 0 1-2.83 0L2 12V2h10l8.59 8.59a2 2 0 0 1 0 2.82z"></path><line x1="7" y1="7" x2="7.01" y2="7"></line></svg>
                        Category Rates
                    </a>
                    <a href="AdminRecyclerPartners.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle></svg>
                        Recycler Partners
                    </a>
                    <a href="AdminSettings.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                        Settings
                    </a>
                </div>
                <a href="Login.aspx" class="sidebar-link sidebar-logout">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#dc2626" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
                    Logout
                </a>
            </aside>

            <main class="portal-content">
                <div class="page-header">
                    <h2>System Settings</h2>
                    <p>Configure platform parameters, API gateways, and admin security credentials in one unified page.</p>
                </div>

                <div class="admin-banner">
                    <div class="admin-meta">
                        <div class="avatar-admin-lg">VV</div>
                        <div>
                            <h4><asp:Label ID="lblAdminProfileName" runat="server" Text="System Admin"></asp:Label></h4>
                            <p>System Administrator • Superuser Privileges</p>
                        </div>
                    </div>
                    <button type="button" class="btn-cred">Change Credentials</button>
                </div>

                <div class="card-box">
                    <h3 class="card-title">General Platform Parameters</h3>
                    <div class="form-grid-2">
                        <div class="form-group">
                            <label class="form-label">Platform Name</label>
                            <asp:TextBox ID="txtPlatformName" runat="server" CssClass="form-control" Text="EcoWaste System Portal"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">System Support Email</label>
                            <asp:TextBox ID="txtSupportEmail" runat="server" CssClass="form-control" Text="support@ewastecore.org"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Support Helpline Phone</label>
                            <asp:TextBox ID="txtHelplinePhone" runat="server" CssClass="form-control" Text="+91 1800 123 4567"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Max Serviceable Distance (km)</label>
                            <asp:TextBox ID="txtMaxDistance" runat="server" CssClass="form-control" Text="50 km from main hub"></asp:TextBox>
                        </div>
                    </div>
                    <asp:Button ID="btnSaveConfig" runat="server" Text="SAVE PLATFORM CONFIG" CssClass="btn-save-green" OnClick="btnSaveConfig_Click" />
                </div>

                <div class="card-box">
                    <h3 class="card-title">API Keys & Security Credentials</h3>
                    <div class="form-grid-2">
                        <div class="form-group">
                            <label class="form-label">Update Master Password</label>
                            <asp:TextBox ID="txtMasterPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••••••••••"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">SMS OTP Gateway API Key</label>
                            <asp:TextBox ID="txtSmsKey" runat="server" CssClass="form-control" Text="sk_live_998347201948271039281"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Payout Gateway Secret Key</label>
                            <asp:TextBox ID="txtPayoutKey" runat="server" CssClass="form-control" Text="pay_secret_882910482910382"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Automated Dispatch</label>
                            <asp:TextBox ID="txtAutoDispatch" runat="server" CssClass="form-control" Text="Auto-Assign Recyclers (Enabled)"></asp:TextBox>
                        </div>
                    </div>

                    <div class="sec-notice">
                        <strong>Security Notice:</strong> API keys control automated user payouts and SMS verification. Always keep secrets confidential.
                    </div>

                    <asp:Button ID="btnUpdateCredentials" runat="server" Text="UPDATE CREDENTIALS" CssClass="btn-save-green" OnClick="btnUpdateCredentials_Click" />
                </div>
            </main>
        </div>
    </div>
</asp:Content>
