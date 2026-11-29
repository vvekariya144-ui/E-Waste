<%@ Page Title="EcoWaste - My Requests" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="MyRequests.aspx.cs" Inherits="E_Waste.MyRequests" %>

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

        .filter-pills {
            display: flex;
            gap: 12px;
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

        .btn-track {
            padding: 8px 18px;
            border-radius: 6px;
            background: #e8f5e9;
            color: #1b6938;
            border: none;
            font-weight: 700;
            font-size: 13px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-track:hover {
            background: #c8e6c9;
        }

        .btn-details {
            padding: 8px 18px;
            border-radius: 6px;
            background: #f3f4f6;
            color: #374151;
            border: none;
            font-weight: 600;
            font-size: 13px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-details:hover {
            background: #e5e7eb;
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
            max-width: 560px;
            width: 90%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            border: 1px solid #e5e7eb;
        }

        .modal-top {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 20px;
        }

        .modal-icon-circle {
            width: 44px;
            height: 44px;
            background: #e8f5e9;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #1b6938;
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

        /* TIMELINE STYLES */
        .timeline-container {
            margin: 24px 0;
            position: relative;
        }

        .timeline-step {
            position: relative;
            padding-left: 36px;
            padding-bottom: 24px;
            border-left: 2px solid #e5e7eb;
        }

        .timeline-step:last-child {
            border-left-color: transparent;
            padding-bottom: 0;
        }

        .timeline-step.completed {
            border-left-color: #1b6938;
        }

        .timeline-step.active {
            border-left-color: #1b6938;
        }

        .timeline-dot {
            position: absolute;
            left: -11px;
            top: 0;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background: #ffffff;
            border: 2px solid #d1d5db;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            color: #9ca3af;
        }

        .timeline-step.completed .timeline-dot {
            background: #1b6938;
            border-color: #1b6938;
            color: #ffffff;
        }

        .timeline-step.active .timeline-dot {
            background: #e0f2fe;
            border-color: #0369a1;
            color: #0369a1;
        }

        .timeline-title {
            font-size: 14px;
            font-weight: 700;
            color: #111827;
        }

        .timeline-sub {
            font-size: 12px;
            color: #6b7280;
            margin-top: 2px;
        }

        .recycler-info-card {
            background: #f9fafb;
            border-radius: 10px;
            padding: 14px 18px;
            border: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .btn-close-modal {
            width: 100%;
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

        .btn-close-modal:hover {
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
                    <a href="MyRequests.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>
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
                <div class="page-header">
                    <h2>My Requests</h2>
                    <p>Track the status and manage all your scheduled e-waste pickup requests.</p>
                </div>

                <div class="filter-pills">
                    <asp:Button ID="btnFilterAll" runat="server" Text="All (4)" CssClass="pill-btn active" OnClick="btnFilterAll_Click" />
                    <asp:Button ID="btnFilterPending" runat="server" Text="Pending (1)" CssClass="pill-btn" OnClick="btnFilterPending_Click" />
                    <asp:Button ID="btnFilterAccepted" runat="server" Text="Accepted (1)" CssClass="pill-btn" OnClick="btnFilterAccepted_Click" />
                    <asp:Button ID="btnFilterCompleted" runat="server" Text="Completed (2)" CssClass="pill-btn" OnClick="btnFilterCompleted_Click" />
                </div>

                <div class="card-table">
                    <asp:GridView ID="gvMyRequests" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" GridLines="None" OnRowCommand="gvMyRequests_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="ReqId" HeaderText="Request ID" HeaderStyle-ForeColor="#1b6938" ItemStyle-Font-Bold="true" />
                            <asp:TemplateField HeaderText="Item Details">
                                <ItemTemplate>
                                    <strong><%# Eval("ItemName") %></strong><br />
                                    <span style="font-size:12px; color:#6b7280;"><%# Eval("ItemDetails") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="ScheduledDate" HeaderText="Scheduled Date & Time" />
                            <asp:BoundField DataField="Price" HeaderText="Price" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# Eval("StatusClass") %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Button ID="btnAction" runat="server" Text='<%# Eval("ActionText") %>' CommandName="Track" CommandArgument='<%# Container.DataItemIndex %>' CssClass='<%# Eval("ActionClass") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </main>
        </div>
    </div>

    <!-- TRACK PICKUP PROGRESS MODAL -->
    <asp:Panel ID="pnlTrackModal" runat="server" Visible="false" CssClass="modal-backdrop">
        <div class="modal-card">
            <div class="modal-top">
                <div class="modal-icon-circle">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                </div>
                <div>
                    <h2><asp:Label ID="lblTrackTitle" runat="server"></asp:Label></h2>
                    <p><asp:Label ID="lblTrackSub" runat="server"></asp:Label></p>
                </div>
            </div>

            <div class="recycler-info-card">
                <div>
                    <div style="font-size:12px; color:#6b7280; font-weight:700; text-transform:uppercase;">Assigned Recycling Partner</div>
                    <strong style="font-size:14px; color:#111827;"><asp:Label ID="lblTrackRecycler" runat="server"></asp:Label></strong>
                </div>
                <div>
                    <span style="font-size:12px; color:#6b7280;">Payout:</span>
                    <strong style="font-size:15px; color:#1b6938; margin-left:4px;"><asp:Label ID="lblTrackPrice" runat="server"></asp:Label></strong>
                    <asp:Label ID="lblTrackStatus" runat="server" style="margin-left:8px;"></asp:Label>
                </div>
            </div>

            <!-- Visual Step-by-Step Timeline -->
            <div class="timeline-container">
                <div id="step1" runat="server" class="timeline-step completed">
                    <div class="timeline-dot">✓</div>
                    <div class="timeline-title">1. Request Submitted</div>
                    <div class="timeline-sub"><asp:Label ID="lblStep1Date" runat="server"></asp:Label> • Household pickup requested</div>
                </div>

                <div id="step2" runat="server" class="timeline-step active">
                    <div class="timeline-dot">2</div>
                    <div class="timeline-title">2. Recycler Partner Assignment</div>
                    <div class="timeline-sub"><asp:Label ID="lblStep2Text" runat="server"></asp:Label></div>
                </div>

                <div id="step3" runat="server" class="timeline-step">
                    <div class="timeline-dot">3</div>
                    <div class="timeline-title">3. Doorstep Pickup & Verification</div>
                    <div class="timeline-sub"><asp:Label ID="lblStep3Text" runat="server"></asp:Label></div>
                </div>

                <div id="step4" runat="server" class="timeline-step">
                    <div class="timeline-dot">4</div>
                    <div class="timeline-title">4. Cash Payout & Reward Credit</div>
                    <div class="timeline-sub"><asp:Label ID="lblStep4Text" runat="server"></asp:Label></div>
                </div>
            </div>

            <asp:Button ID="btnCloseTrackModal" runat="server" Text="CLOSE TRACKING" CssClass="btn-close-modal" OnClick="btnCloseTrackModal_Click" CausesValidation="false" />
        </div>
    </asp:Panel>
</asp:Content>
