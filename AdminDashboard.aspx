<%@ Page Title="EcoWaste - Admin Overview" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="E_Waste.AdminDashboard" %>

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
            transition: all 0.2s;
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

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            padding: 14px 24px;
            border-radius: 16px;
            border: 1px solid #e5e7eb;
        }

        .search-box {
            padding: 10px 16px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            width: 340px;
            font-size: 14px;
            outline: none;
        }

        .search-box:focus {
            border-color: #1b6938;
        }

        .admin-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar-admin {
            width: 40px;
            height: 40px;
            background: #1b6938;
            color: #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 14px;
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

        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .metric-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 20px;
            border: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .metric-card.highlight {
            background: #1b6938;
            color: #ffffff;
        }

        .metric-lbl {
            font-size: 12px;
            color: #6b7280;
        }

        .metric-card.highlight .metric-lbl {
            color: #a3cfa7;
        }

        .metric-val {
            font-size: 26px;
            font-weight: 800;
            margin-top: 4px;
        }

        .metric-icon {
            width: 38px;
            height: 38px;
            background: #f3f4f6;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            color: #1b6938;
        }

        .card-table {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e5e7eb;
        }

        .table-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }

        .table-header-row h3 {
            font-size: 18px;
            font-weight: 800;
        }

        .custom-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .custom-grid th {
            text-align: left;
            padding: 12px 16px;
            background: #f9fafb;
            color: #6b7280;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            border-bottom: 1px solid #e5e7eb;
        }

        .custom-grid td {
            padding: 16px;
            border-bottom: 1px solid #f3f4f6;
            font-size: 14px;
        }

        .badge-pending {
            background: #fef3c7;
            color: #d97706;
            padding: 4px 12px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 12px;
        }

        .badge-accepted {
            background: #e0f2fe;
            color: #0369a1;
            padding: 4px 12px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 12px;
        }

        .badge-completed {
            background: #dcfce7;
            color: #15803d;
            padding: 4px 12px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 12px;
        }

        .btn-review {
            padding: 6px 16px;
            border-radius: 6px;
            background: #1b6938;
            color: #ffffff;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <!-- Admin Sidebar Navigation -->
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="AdminDashboard.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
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
                    <a href="AdminSettings.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
                        Settings
                    </a>
                </div>
                <a href="Login.aspx" class="sidebar-link sidebar-logout">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#dc2626" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path><polyline points="16 17 21 12 16 7"></polyline><line x1="21" y1="12" x2="9" y2="12"></line></svg>
                    Logout
                </a>
            </aside>

            <!-- Main Portal Content -->
            <main class="portal-content">
                <div class="top-bar">
                    <input type="text" class="search-box" placeholder="Search requests, users, or items..." />
                    <div class="admin-profile">
                        <div class="avatar-admin"><asp:Label ID="lblAdminInitials" runat="server" Text="AD"></asp:Label></div>
                        <div>
                            <h5 style="font-size:14px; font-weight:700; color:#111827;"><asp:Label ID="lblAdminName" runat="server" Text="Admin"></asp:Label></h5>
                            <p style="font-size:12px; color:#6b7280;">System Administrator</p>
                        </div>
                    </div>
                </div>

                <div class="page-header">
                    <h2>Admin Overview</h2>
                    <p>Monitor live platform metrics, user request queues, and waste processing operations.</p>
                </div>

                <div class="metrics-grid">
                    <div class="metric-card">
                        <div>
                            <div class="metric-lbl">Registered Users</div>
                            <div class="metric-val"><asp:Label ID="lblRegUsers" runat="server" Text="0"></asp:Label></div>
                        </div>
                        <div class="metric-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg></div>
                    </div>

                    <div class="metric-card">
                        <div>
                            <div class="metric-lbl">Total Pickup Requests</div>
                            <div class="metric-val"><asp:Label ID="lblTotalRequests" runat="server" Text="0"></asp:Label></div>
                        </div>
                        <div class="metric-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path></svg></div>
                    </div>

                    <div class="metric-card">
                        <div>
                            <div class="metric-lbl">Total Recycled E-Waste</div>
                            <div class="metric-val"><asp:Label ID="lblTotalRecycled" runat="server" Text="0 Units"></asp:Label></div>
                        </div>
                        <div class="metric-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M7 19H3V5h4M10 19h4V5h-4M17 19h4V5h-4"></path></svg></div>
                    </div>

                    <div class="metric-card highlight">
                        <div>
                            <div class="metric-lbl">Total User Earnings Paid</div>
                            <div class="metric-val"><asp:Label ID="lblTotalPaid" runat="server" Text="₹ 0"></asp:Label></div>
                        </div>
                        <div class="metric-icon" style="background:rgba(255,255,255,0.2); color:#fff;"><svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M6 3h12M6 8h12M6 13h6a4 4 0 0 0 4-4M6 13l8 8"></path></svg></div>
                    </div>
                </div>

                <div class="card-table">
                    <div class="table-header-row">
                        <h3>Recent Pickup Queue</h3>
                        <a href="AdminPickupRequests.aspx" style="color:#1b6938; font-weight:700; text-decoration:none; font-size:13px;">Manage All Requests ›</a>
                    </div>

                    <asp:GridView ID="gvAdminQueue" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="User">
                                <ItemTemplate>
                                    <strong><%# Eval("UserName") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("UserEmail") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Item & Category">
                                <ItemTemplate>
                                    <strong><%# Eval("ItemName") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("Category") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="DateTime" HeaderText="Date & Time" />
                            <asp:BoundField DataField="Price" HeaderText="Price" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <a href="AdminPickupRequests.aspx" class="btn-review">Review</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </main>
        </div>
    </div>
</asp:Content>
