<%@ Page Title="Categories" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="inventra.Categories" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <p class="text-muted small mb-0">Organize inventory into structured product categories (Admin only).</p>
        <a href="CategoryForm.aspx" class="btn btn-inv-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>Add Category
        </a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="inv-card">
        <div class="table-responsive">
            <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="false" DataKeyNames="Id"
    AllowPaging="true" PageSize="10"
    CssClass="table inv-table align-middle" GridLines="None"
    OnPageIndexChanging="gvCategories_PageIndexChanging"
    OnRowCommand="gvCategories_RowCommand">
    <PagerStyle CssClass="inv-pager" />
    <PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" ItemStyle-Width="70px" />
                    <asp:TemplateField HeaderText="Category Name">
                        <ItemTemplate>
                            <span class="fw-semibold text-dark"><%# Eval("Name") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Description" HeaderText="Description" />
                    <asp:BoundField DataField="CreatedAt" HeaderText="Created (UTC)" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="165px">
                        <ItemTemplate>
                            <a href='<%# "CategoryForm.aspx?id=" + Eval("Id") %>' class="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil"></i> Edit
                            </a>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteCat"
                                CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-danger"
                                OnClientClick="return confirm('Delete this category? Categories with active products cannot be deleted.');">
                                <i class="bi bi-trash"></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-5 text-center text-muted">
                        <i class="bi bi-tags fs-2 d-block mb-2"></i>
                        <div class="fw-medium">No categories yet</div>
                        <div class="small">Create your first category to start grouping products.</div>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>