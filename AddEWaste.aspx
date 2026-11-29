<%@ Page Title="EcoWaste - Add E-Waste Item" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeFile="AddEWaste.aspx.cs" Inherits="E_Waste.AddEWaste" %>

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

        .form-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 24px;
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
            font-weight: 800;
            margin-bottom: 20px;
            color: #111827;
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

        .upload-dropzone {
            border: 2px dashed #a3cfa7;
            border-radius: 12px;
            padding: 28px 24px;
            text-align: center;
            background: #eef7f0;
            cursor: pointer;
        }

        .upload-icon-circle {
            width: 36px;
            height: 36px;
            background: #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            color: #1b6938;
        }

        .address-box {
            background: #f9fafb;
            padding: 16px;
            border-radius: 10px;
            border: 1px solid #e5e7eb;
            font-size: 13px;
            margin-bottom: 20px;
        }

        .address-box h5 {
            font-size: 14px;
            font-weight: 700;
            margin-bottom: 4px;
            color: #111827;
        }

        .address-box p {
            color: #6b7280;
        }

        .price-banner {
            background: #e8f5e9;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 24px;
            border: 1px solid #c8e6c9;
        }

        .price-lbl {
            font-size: 12px;
            color: #1b6938;
            font-weight: 600;
        }

        .price-val {
            font-size: 32px;
            font-weight: 800;
            color: #1b6938;
            margin-top: 4px;
        }

        .btn-confirm-booking {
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

        .btn-confirm-booking:hover {
            background: #14532d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="portal-wrapper">
        <div class="portal-layout">
            <!-- Sidebar Navigation -->
            <aside class="sidebar">
                <div class="sidebar-menu">
                    <a href="UserDashboard.aspx" class="sidebar-link">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        Dashboard
                    </a>
                    <a href="AddEWaste.aspx" class="sidebar-link active">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#1b6938" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="16"></line><line x1="8" y1="12" x2="16" y2="12"></line></svg>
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

            <!-- Form Content -->
            <main class="portal-content">
                <div class="page-header">
                    <h2>Add E-Waste Item</h2>
                    <p>Fill in the details about your electronic waste to schedule a free pickup.</p>
                </div>

                <div class="form-grid">
                    <div class="card-box">
                        <h3 class="card-title">Item Details</h3>

                        <div class="form-group">
                            <label class="form-label">Select Category</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                                <asp:ListItem Value="390">Laptops & Computers (₹ 390 / piece)</asp:ListItem>
                                <asp:ListItem Value="50">Mobiles & Tablets (₹ 50 / piece)</asp:ListItem>
                                <asp:ListItem Value="250">Printers & Scanners (₹ 250 / piece)</asp:ListItem>
                                <asp:ListItem Value="20">Batteries & Power Storage (₹ 20 / kg)</asp:ListItem>
                                <asp:ListItem Value="40">Computer Accessories (₹ 40 / piece)</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Item Name</label>
                            <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control" placeholder="e.g. Old Dell Laptop"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvItemName" runat="server" ControlToValidate="txtItemName" 
                                ErrorMessage="Item name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddWaste"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Quantity (Units)</label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" Text="1" TextMode="Number" min="1" AutoPostBack="true" OnTextChanged="txtQuantity_TextChanged" placeholder="Enter quantity (e.g. 5, 10, 50)"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" ControlToValidate="txtQuantity" 
                                ErrorMessage="Quantity is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddWaste"></asp:RequiredFieldValidator>
                            <asp:RangeValidator ID="rvQuantity" runat="server" ControlToValidate="txtQuantity" Type="Integer" MinimumValue="1" MaximumValue="999999"
                                ErrorMessage="Please enter a valid quantity of 1 or more." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddWaste"></asp:RangeValidator>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Description / Condition</label>
                            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Old Dell Laptop, screen broken but battery intact..."></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" 
                                ErrorMessage="Description / condition is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddWaste"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Upload Photos</label>
                            <div class="upload-dropzone">
                                <div class="upload-icon-circle">
                                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                                </div>
                                <strong>Click to upload image</strong><br />
                                <span style="font-size:12px; color:#6b7280; margin-top:4px; display:inline-block;">PNG, JPG up to 5MB</span>
                                <asp:FileUpload ID="filePhoto" runat="server" Style="display:block; margin:10px auto 0;" />
                            </div>
                        </div>
                    </div>

                    <div class="card-box">
                        <h3 class="card-title">Pickup & Schedule</h3>

                        <div class="form-group">
                            <label class="form-label">Pickup Date</label>
                            <asp:TextBox ID="txtPickupDate" runat="server" TextMode="Date" CssClass="form-control" Text="2026-07-23"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPickupDate" runat="server" ControlToValidate="txtPickupDate" 
                                ErrorMessage="Pickup date is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgAddWaste"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Pickup Time Slot</label>
                            <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-control">
                                <asp:ListItem>10:00 AM - 12:00 PM</asp:ListItem>
                                <asp:ListItem>12:00 PM - 03:00 PM</asp:ListItem>
                                <asp:ListItem>03:00 PM - 06:00 PM</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Pickup Address</label>
                            <div class="address-box">
                                <h5><asp:Label ID="lblAddressHeader" runat="server" Text="B-50, SHIV RESIDENCY"></asp:Label></h5>
                                <p><asp:Label ID="lblAddressText" runat="server" Text="LILIYA ROAD, AMRELI, GUJARAT - 365601"></asp:Label></p>
                                <asp:LinkButton ID="btnToggleChangeAddress" runat="server" OnClick="btnToggleChangeAddress_Click" Style="color:#1b6938; font-weight:700; font-size:12px; display:inline-block; margin-top:4px;" CausesValidation="false">Change Address</asp:LinkButton>
                            </div>
                            <asp:Panel ID="pnlEditAddress" runat="server" Visible="false" Style="background:#f3f4f6; padding:14px; border-radius:10px; margin-top:10px; border:1px solid #e5e7eb;">
                                <label class="form-label" style="font-size:12px;">House / Building Name</label>
                                <asp:TextBox ID="txtAddressLine1" runat="server" CssClass="form-control" Style="margin-bottom:4px;" Text="B-50, SHIV RESIDENCY"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAddress1" runat="server" ControlToValidate="txtAddressLine1" 
                                    ErrorMessage="House / Building name is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgSaveAddr"></asp:RequiredFieldValidator>
                                
                                <label class="form-label" style="font-size:12px; margin-top:8px;">Street, City & Pincode</label>
                                <asp:TextBox ID="txtAddressLine2" runat="server" CssClass="form-control" Style="margin-bottom:4px;" Text="LILIYA ROAD, AMRELI, GUJARAT - 365601"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvAddress2" runat="server" ControlToValidate="txtAddressLine2" 
                                    ErrorMessage="Street, City & Pincode is required." CssClass="val-error" Display="Dynamic" ValidationGroup="vgSaveAddr"></asp:RequiredFieldValidator>

                                <asp:Button ID="btnSaveAddress" runat="server" Text="Save Address" Style="margin-top:10px; padding:6px 14px; font-size:12px; border:none; background:#1b6938; color:#fff; border-radius:6px; font-weight:700; cursor:pointer;" OnClick="btnSaveAddress_Click" ValidationGroup="vgSaveAddr" />
                            </asp:Panel>
                        </div>

                        <div class="price-banner">
                            <div class="price-lbl">Estimated Price You Earn</div>
                            <div class="price-val">
                                <asp:Label ID="lblEstimatedPrice" runat="server" Text="₹ 390.00"></asp:Label>
                            </div>
                        </div>

                        <asp:Button ID="btnConfirmBooking" runat="server" Text="CONFIRM BOOKING" CssClass="btn-confirm-booking" 
                            ValidationGroup="vgAddWaste" OnClick="btnConfirmBooking_Click" />
                    </div>
                </div>
            </main>
        </div>
    </div>
</asp:Content>
