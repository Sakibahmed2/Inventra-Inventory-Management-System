<%@ Page Title="User Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserForm.aspx.cs" Inherits="inventra.UserForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="inv-form-wrap" style="max-width: 820px;">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

        <div class="inv-form-card">
            <div class="inv-form-header">
                <div class="d-flex align-items-center gap-3">
                    <div class="inv-form-header-icon"><i class="bi bi-person-gear"></i></div>
                    <div>
                        <h4 class="fw-bold mb-0"><asp:Label ID="lblTitle" runat="server" Text="Add User"></asp:Label></h4>
                        <p class="text-muted small mb-0">Configure account details, role permissions, and status.</p>
                    </div>
                </div>
                <a href="Users.aspx" class="btn btn-outline-secondary btn-sm px-3">
                    <i class="bi bi-arrow-left me-1"></i>Back to Users
                </a>
            </div>

            <div class="inv-form-body">
                <div class="row g-4">
                    <div class="col-md-6">
                        <label class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="e.g. john.doe"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="e.g. John Doe"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Role</label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Staff" Value="Staff"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label"><asp:Label ID="lblPasswordLabel" runat="server" Text="Password"></asp:Label></label>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Minimum 6 characters"></asp:TextBox>
                        <asp:Label ID="lblPwHint" runat="server" CssClass="form-text text-muted small" Visible="false"
                            Text="Leave blank to keep the current password."></asp:Label>
                    </div>
                    <div class="col-12">
                        <div class="form-check form-switch">
                            <asp:CheckBox ID="chkIsActive" runat="server" Checked="true" CssClass="form-check-input" />
                            <label class="form-check-label fw-semibold small ms-1">Account Active</label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="inv-form-footer">
                <a href="Users.aspx" class="btn btn-outline-secondary px-4">Cancel</a>
                <asp:Button ID="btnSave" runat="server" Text="Save User" CssClass="btn btn-inv-primary px-4" OnClick="btnSave_Click" />
            </div>
        </div>
    </div>
</asp:Content>