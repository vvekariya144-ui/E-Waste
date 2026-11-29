<%@ Page Title="EcoWaste - User Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="UserDashboard.aspx.cs" Inherits="E_Waste.UserDashboard" %>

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

        .user-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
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

        .user-info h5 {
            font-size: 14px;
            font-weight: 700;
            color: #111827;
        }

        .user-info p {
            font-size: 12px;
            color: #6b7280;
        }

        .welcome-header h2 {
            font-size: 26px;
            font-weight: 800;
            color: #111827;
        }

        .welcome-header p {
            color: #6b7280;
            font-size: 14px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .stat-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 20px;
            border: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .stat-card.dark {
            background: #1b6938;
            color: #ffffff;
        }

        .stat-val {
            font-size: 24px;
            font-weight: 800;
            margin-top: 4px;
        }

        .stat-lbl {
            font-size: 12px;
            color: #6b7280;
        }

        .stat-card.dark .stat-lbl {
            color: #a3cfa7;
        }

        .stat-badge {
            width: 42px;
            height: 42px;
            background: #f3f4f6;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
        }

        .stat-card.dark .stat-badge {
            background: rgba(255, 255, 255, 0.2);
            color: #ffffff;
        }

        .quick-actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .action-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 20px;
            border: 1px solid #e5e7eb;
            display: flex;
            align-items: center;
            gap: 16px;
            text-decoration: none;
            color: #111827;
            font-weight: 700;
            font-size: 15px;
            transition: border-color 0.2s;
        }

        .action-card:hover {
            border-color: #1b6938;
        }

        .action-icon {
            width: 42px;
            height: 42px;
            background: #e8f5e9;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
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

        .badge-completed {
            background: #dcfce7;
            color: #15803d;
            padding: 4px 12px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 12px;
        }

        .btn-table-action {
            color: #1b6938;
            text-decoration: none;
            font-weight: 700;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <!-- Sidebar Navigation -->
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="UserDashboard.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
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
                    <a href="ProfileSettings.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"></path></svg>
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
                <div class="top-bar">
                    <input type="text" class="search-box" placeholder="Search waste items (Laptop, TV...)" />
                    <div class="user-profile">
                        <div class="avatar"><asp:Label ID="lblAvatarInitials" runat="server" Text="U"></asp:Label></div>
                        <div class="user-info">
                            <h5><asp:Label ID="lblUserName" runat="server" Text="User"></asp:Label></h5>
                            <p>User Account</p>
                        </div>
                    </div>
                </div>

                <div class="welcome-header">
                    <h2>Hello, <asp:Label ID="lblGreetingName" runat="server" Text="User"></asp:Label>!</h2>
                    <p>Let's recycle e-waste and earn rewards today.</p>
                </div>

                <!-- 4 STAT CARDS WITH SVG ICONS -->
                <div class="stats-grid">
                    <div class="stat-card dark">
                        <div>
                            <div class="stat-lbl">Total Earned Price</div>
                            <div class="stat-val"><asp:Label ID="lblTotalEarned" runat="server" Text="₹ 0"></asp:Label></div>
                        </div>
                        <div class="stat-badge">
                            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="6" width="20" height="12" rx="2"></rect><circle cx="12" cy="12" r="2"></circle><path d="M6 12h.01M18 12h.01"></path></svg>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div>
                            <div class="stat-lbl">Pending Pickups</div>
                            <div class="stat-val"><asp:Label ID="lblPendingCount" runat="server" Text="0"></asp:Label></div>
                        </div>
                        <div class="stat-badge">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div>
                            <div class="stat-lbl">Completed Pickups</div>
                            <div class="stat-val"><asp:Label ID="lblCompletedCount" runat="server" Text="0"></asp:Label></div>
                        </div>
                        <div class="stat-badge">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div>
                            <div class="stat-lbl">Reward Points</div>
                            <div class="stat-val"><asp:Label ID="lblRewardPoints" runat="server" Text="0 PTS"></asp:Label></div>
                        </div>
                        <div class="stat-badge">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#d97706" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                        </div>
                    </div>
                </div>

                <h3 style="font-size:18px; font-weight:800; color:#111827;">Quick Actions</h3>
                <div class="quick-actions-grid">
                    <a href="AddEWaste.aspx" class="action-card">
                        <div class="action-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                        </div>
                        <div>Add New E-Waste</div>
                    </a>
                    <a href="MyRequests.aspx" class="action-card">
                        <div class="action-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
                        </div>
                        <div>View All Requests</div>
                    </a>
                    <a href="RecyclingHistory.aspx" class="action-card">
                        <div class="action-icon">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 12a8 8 0 1 1-2.4-5.7L20 9"></path><polyline points="15 9 20 9 20 4"></polyline></svg>
                        </div>
                        <div>Recycling History</div>
                    </a>
                </div>

                <div class="card-table">
                    <div class="table-header-row">
                        <h3>Recent Pickup Requests</h3>
                        <a href="MyRequests.aspx" class="btn-table-action">View All &rsaquo;</a>
                    </div>

                    <asp:GridView ID="gvRecentPickups" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None">
                        <Columns>
                            <asp:TemplateField HeaderText="Item Name">
                                <ItemTemplate>
                                    <strong><%# Eval("ItemName") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("ItemDesc") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="PickupDate" HeaderText="Pickup Date" />
                            <asp:BoundField DataField="EstimatedPrice" HeaderText="Estimated Price" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <a href="MyRequests.aspx" class="btn-table-action">Details &rsaquo;</a>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </main>
        </div>
    </div>
</asp:Content>
