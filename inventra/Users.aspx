<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="inventra.Users" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <p class="text-muted small mb-0">Manage Admin and Staff accounts, roles, and access status.</p>
        <a href="UserForm.aspx" class="btn btn-inv-primary btn-sm">
            <i class="bi bi-person-plus me-1"></i>Add User
        </a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="inv-card">
        <div class="table-responsive">
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" DataKeyNames="Id"
    AllowPaging="true" PageSize="10"
    CssClass="table inv-table align-middle" GridLines="None"
    OnPageIndexChanging="gvUsers_PageIndexChanging"
    OnRowCommand="gvUsers_RowCommand">
    <PagerStyle CssClass="inv-pager" />
    <PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                <Columns>
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                    <asp:BoundField DataField="FullName" HeaderText="Full Name" />
                    <asp:TemplateField HeaderText="Role">
                        <ItemTemplate>
                            <span class='<%# Eval("Role").ToString() == "Admin" ? "inv-badge inv-badge-primary" : "inv-badge inv-badge-warning" %>'>
                                <%# Eval("Role") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("IsActive")) ? "inv-badge inv-badge-success" : "inv-badge inv-badge-danger" %>'>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Active" : "Inactive" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="CreatedAt" HeaderText="Created (UTC)" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="220px">
                        <ItemTemplate>
                            <a href='<%# "UserForm.aspx?id=" + Eval("Id") %>' class="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil"></i> Edit
                            </a>
                            <asp:LinkButton ID="lnkToggle" runat="server"
                                CommandName='<%# Convert.ToBoolean(Eval("IsActive")) ? "Deactivate" : "Activate" %>'
                                CommandArgument='<%# Eval("Id") %>'
                                CssClass='<%# Convert.ToBoolean(Eval("IsActive")) ? "btn btn-sm btn-outline-danger" : "btn btn-sm btn-outline-success" %>'>
                                <%# Convert.ToBoolean(Eval("IsActive")) ? "Deactivate" : "Activate" %>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>