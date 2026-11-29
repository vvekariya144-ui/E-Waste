<%@ Page Title="EcoWaste - Pickup Request Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AdminPickupRequests.aspx.cs" Inherits="E_Waste.AdminPickupRequests" %>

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

        .filter-pills {
            display: flex;
            gap: 10px;
        }

        .pill-btn {
            padding: 8px 18px;
            border-radius: 20px;
            border: 1px solid #d1d5db;
            background: #ffffff;
            color: #374151;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .pill-btn.active, .pill-btn:hover {
            background: #1b6938;
            color: #ffffff;
            border-color: #1b6938;
        }

        .card-table {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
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

        .btn-assign {
            padding: 8px 16px;
            border-radius: 6px;
            background: #1b6938;
            color: #ffffff;
            border: none;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-assign:hover {
            background: #14532d;
        }

        /* MODAL STYLES */
        .modal-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2000;
        }

        .modal-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 32px;
            max-width: 520px;
            width: 90%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            border: 1px solid #e5e7eb;
        }

        .modal-top {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 24px;
        }

        .modal-icon-circle {
            width: 44px;
            height: 44px;
            background: #eef7f0;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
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
        }

        .form-control:focus {
            border-color: #1b6938;
        }

        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 20px;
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
        }

        .btn-confirm-assign {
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

        .btn-confirm-assign:hover {
            background: #14532d;
        }

        .alert-success {
            background: #dcfce7;
            color: #15803d;
            padding: 14px 20px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 14px;
            border: 1px solid #bbf7d0;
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
                    <a href="AdminPickupRequests.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="16.5" y1="9.4" x2="7.5" y2="4.21"></line><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path><polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline><line x1="12" y1="22.08" x2="12" y2="12"></line></svg>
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

            <main class="portal-content">
                <div class="page-header">
                    <h2>Pickup Request Management</h2>
                    <p>Review user-submitted requests, assign recycler partners, and track disposal progress.</p>
                </div>

                <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert-success">
                    <asp:Label ID="lblAlertMessage" runat="server"></asp:Label>
                </asp:Panel>

                <div class="filter-pills">
                    <asp:Button ID="btnFilterAll" runat="server" Text="All" CommandArgument="All" CssClass="pill-btn active" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnFilterPending" runat="server" Text="Pending" CommandArgument="Pending" CssClass="pill-btn" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnFilterAccepted" runat="server" Text="Accepted" CommandArgument="Accepted" CssClass="pill-btn" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnFilterCompleted" runat="server" Text="Completed" CommandArgument="Completed" CssClass="pill-btn" OnClick="btnFilter_Click" />
                </div>

                <div class="card-table">
                    <asp:GridView ID="gvAdminRequests" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None" OnRowCommand="gvAdminRequests_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="Request ID / User">
                                <ItemTemplate>
                                    <strong><%# Eval("ReqIdUser") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("UserEmail") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Item & Category">
                                <ItemTemplate>
                                    <strong><%# Eval("ItemName") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("Category") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="PickupSchedule" HeaderText="Pickup Schedule" />
                            <asp:BoundField DataField="UserEarning" HeaderText="User Earning" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action / Assign">
                                <ItemTemplate>
                                    <asp:Button ID="btnAction" runat="server" Text='<%# Eval("ActionText") %>' 
                                        CommandName='<%# Eval("ActionCommand") %>' 
                                        CommandArgument='<%# Container.DataItemIndex %>' 
                                        CssClass="btn-assign" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </main>
        </div>
    </div>

    <!-- ASSIGN RECYCLER PARTNER MODAL -->
    <asp:Panel ID="pnlAssignModal" runat="server" Visible="false" CssClass="modal-backdrop">
        <div class="modal-card">
            <div class="modal-top">
                <div class="modal-icon-circle">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                </div>
                <div>
                    <h2>Assign Recycler Partner</h2>
                    <p>Select an authorized recycling agency for doorstep pickup & processing.</p>
                </div>
            </div>

            <asp:HiddenField ID="hfSelectedRowIndex" runat="server" />

            <div class="form-group" style="background:#f9fafb; padding:14px; border-radius:8px; border:1px solid #e5e7eb;">
                <div style="font-size:12px; color:#6b7280; font-weight:700; text-transform:uppercase;">Selected Request</div>
                <strong style="font-size:15px; color:#111827;"><asp:Label ID="lblModalReqId" runat="server"></asp:Label></strong><br />
                <span style="font-size:13px; color:#4b5563;"><asp:Label ID="lblModalItem" runat="server"></asp:Label></span>
            </div>

            <div class="form-group">
                <label class="form-label">Select Authorized Recycler Partner</label>
                <asp:DropDownList ID="ddlRecyclerAgency" runat="server" CssClass="form-control">
                    <asp:ListItem Value="GreenCycle">GreenCycle Solutions Pvt Ltd (Amreli & Rajkot Zone)</asp:ListItem>
                    <asp:ListItem Value="EcoShred">EcoShred Recycling Ltd (Ahmedabad Central)</asp:ListItem>
                    <asp:ListItem Value="SuratCleanTech">Surat CleanTech Processors (Surat South Zone)</asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="btn-group">
                <asp:Button ID="btnCancelAssign" runat="server" Text="CANCEL" CssClass="btn-cancel" OnClick="btnCancelAssign_Click" CausesValidation="false" />
                <asp:Button ID="btnConfirmAssign" runat="server" Text="CONFIRM ASSIGNMENT" CssClass="btn-confirm-assign" OnClick="btnConfirmAssign_Click" />
            </div>
        </div>
    </asp:Panel>
</asp:Content>
